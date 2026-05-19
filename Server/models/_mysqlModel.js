
const { DataTypes } = require('sequelize');
const bcrypt = require('bcrypt');
const crypto = require('crypto');
const { sequelize } = require('../configs/ConnectDB');

function deepClone(obj) {
  return JSON.parse(JSON.stringify(obj || {}));
}

function getPath(obj, path) {
  if (!obj || !path) return undefined;
  return String(path).split('.').reduce((acc, key) => acc == null ? undefined : acc[key], obj);
}

function setPath(obj, path, value) {
  const keys = String(path).split('.');
  let cur = obj;
  while (keys.length > 1) {
    const k = keys.shift();
    if (cur[k] == null || typeof cur[k] !== 'object') cur[k] = {};
    cur = cur[k];
  }
  cur[keys[0]] = value;
}

function unsetPath(obj, path) {
  const keys = String(path).split('.');
  let cur = obj;
  while (keys.length > 1) {
    cur = cur?.[keys.shift()];
    if (!cur) return;
  }
  delete cur[keys[0]];
}

function normalizeId(v) {
  if (v == null) return v;
  return String(v);
}

function matchesCondition(value, condition) {
  if (condition && typeof condition === 'object' && !(condition instanceof RegExp) && !Array.isArray(condition)) {
    if (condition.$regex !== undefined) {
      const flags = condition.$options || 'i';
      const re = condition.$regex instanceof RegExp ? condition.$regex : new RegExp(condition.$regex, flags);
      return re.test(String(value ?? ''));
    }
    if (condition.$gt !== undefined) return value > condition.$gt;
    if (condition.$lt !== undefined) return value < condition.$lt;
    if (condition.$gte !== undefined) return value >= condition.$gte;
    if (condition.$lte !== undefined) return value <= condition.$lte;
  }
  return normalizeId(value) === normalizeId(condition);
}

function matchesFilter(doc, filter = {}) {
  return Object.entries(filter || {}).every(([key, condition]) => {
    const realKey = key === '_id' ? '_id' : key;
    const value = getPath(doc, realKey);
    if (Array.isArray(value)) {
      return value.some(v => matchesCondition(v, condition));
    }
    return matchesCondition(value, condition);
  });
}

function applyUpdate(doc, update = {}, options = {}) {
  const data = deepClone(doc);

  for (const [key, value] of Object.entries(update || {})) {
    if (key === '$inc') {
      for (const [path, inc] of Object.entries(value)) setPath(data, path, Number(getPath(data, path) || 0) + Number(inc));
    } else if (key === '$push') {
      for (const [path, pushValue] of Object.entries(value)) {
        const arr = getPath(data, path) || [];
        if (pushValue && pushValue.$each) arr.push(...pushValue.$each);
        else arr.push(pushValue);
        setPath(data, path, arr);
      }
    } else if (key === '$pull') {
      for (const [path, pullValue] of Object.entries(value)) {
        const arr = getPath(data, path) || [];
        setPath(data, path, arr.filter(item => normalizeId(item) !== normalizeId(pullValue)));
      }
    } else if (key === '$unset') {
      for (const path of Object.keys(value)) unsetPath(data, path);
    } else if (key === '$set') {
      for (const [path, setValue] of Object.entries(value)) {
        if (path.startsWith('rating.$[elem].')) {
          const field = path.replace('rating.$[elem].', '');
          const postedBy = options?.arrayFilters?.[0]?.['elem.postedBy'];
          data.rating = (data.rating || []).map(r => normalizeId(r.postedBy) === normalizeId(postedBy) ? { ...r, [field]: setValue } : r);
        } else {
          setPath(data, path, setValue);
        }
      }
    } else {
      data[key] = value;
    }
  }
  return data;
}

class Query {
  constructor(executor) {
    this.executor = executor;
    this._select = null;
    this._sort = null;
    this._skip = 0;
    this._limit = null;
    this._lean = false;
  }
  populate() { return this; }
  select(fields) { this._select = fields; return this; }
  sort(criteria) { this._sort = criteria; return this; }
  skip(n) { this._skip = Number(n) || 0; return this; }
  limit(n) { this._limit = Number(n) || null; return this; }
  lean() { this._lean = true; return this; }
  async exec() {
    let result = await this.executor();
    const isArray = Array.isArray(result);
    let rows = isArray ? result : (result ? [result] : []);

    if (this._sort) {
      const entries = typeof this._sort === 'object' ? Object.entries(this._sort) : [];
      rows.sort((a, b) => {
        for (const [k, dir] of entries) {
          const av = getPath(a, k), bv = getPath(b, k);
          if (av < bv) return dir === -1 ? 1 : -1;
          if (av > bv) return dir === -1 ? -1 : 1;
        }
        return 0;
      });
    }

    if (this._skip) rows = rows.slice(this._skip);
    if (this._limit != null) rows = rows.slice(0, this._limit);

    rows = rows.map(r => applySelect(r, this._select, this._lean));
    return isArray ? rows : (rows[0] || null);
  }
  then(resolve, reject) { return this.exec().then(resolve, reject); }
  catch(reject) { return this.exec().catch(reject); }
}

function applySelect(doc, select, lean) {
  if (!doc) return doc;
  let out = lean || typeof doc.toObject !== 'function' ? deepClone(doc) : doc;
  if (select && typeof select === 'string') {
    const excludes = select.split(/\s+/).filter(Boolean).filter(f => f.startsWith('-')).map(f => f.slice(1));
    if (excludes.length) {
      out = typeof out.toObject === 'function' ? out.toObject() : deepClone(out);
      excludes.forEach(f => unsetPath(out, f));
    }
  }
  return out;
}

function createDocumentClass(name, defaults = {}) {
  const Row = sequelize.define(name, {
    data: { type: DataTypes.TEXT('long'), allowNull: false }
  }, { tableName: name.toLowerCase() + 's' });

  class Doc {
    constructor(data = {}, row = null) {
      Object.assign(this, deepClone(defaults), deepClone(data));
      this._row = row || null;
      if (row) {
        this.id = row.id;
        this._id = String(row.id);
      }
    }

    toObject() {
      const out = {};
      for (const [k, v] of Object.entries(this)) {
        if (k !== '_row') out[k] = v;
      }
      return deepClone(out);
    }

    async save() {
      if (name === 'User' && this.password && !String(this.password).startsWith('$2')) {
        this.password = await bcrypt.hash(this.password, 10);
      }
      const payload = this.toObject();
      delete payload.id;
      if (this._row) {
        await this._row.update({ data: JSON.stringify(payload) });
      } else {
        const row = await Row.create({ data: JSON.stringify(payload) });
        this._row = row;
        this.id = row.id;
        this._id = String(row.id);
        payload._id = this._id;
        await row.update({ data: JSON.stringify(payload) });
      }
      return this;
    }

    async isCorrectPassword(password) {
      return bcrypt.compare(password, this.password || '');
    }

    createPasswordChangeToken() {
      const resetToken = crypto.randomBytes(32).toString('hex');
      this.passwordResetToken = crypto.createHash('sha256').update(resetToken).digest('hex');
      this.passwordResetExpires = Date.now() + 15 * 60 * 1000;
      return resetToken;
    }

    static async _allDocs() {
      const rows = await Row.findAll();
      return rows.map(row => {
        let data = {};
        try { data = JSON.parse(row.data || '{}'); } catch (_) {}
        data._id = String(row.id);
        data.id = row.id;
        return new Doc(data, row);
      });
    }

    static async _findOneNow(filter = {}) {
      const docs = await Doc._allDocs();
      return docs.find(d => matchesFilter(d.toObject(), filter)) || null;
    }

    static create(data) {
      return (async () => {
        const doc = new Doc(data);
        await doc.save();
        return doc;
      })();
    }

    static find(filter = {}) {
      return new Query(async () => {
        const docs = await Doc._allDocs();
        return docs.filter(d => matchesFilter(d.toObject(), filter));
      });
    }

    static findOne(filter = {}) {
      return new Query(async () => Doc._findOneNow(filter));
    }

    static findById(id) {
      return new Query(async () => {
        const row = await Row.findByPk(id);
        if (!row) return null;
        let data = {};
        try { data = JSON.parse(row.data || '{}'); } catch (_) {}
        data._id = String(row.id);
        data.id = row.id;
        return new Doc(data, row);
      });
    }

    static findByIdAndUpdate(id, update = {}, options = {}) {
      return new Query(async () => {
        const doc = await Doc.findById(id);
        if (!doc) return null;
        const updated = applyUpdate(doc.toObject(), update, options);
        Object.assign(doc, updated);
        await doc.save();
        return doc;
      });
    }

    static findOneAndUpdate(filter = {}, update = {}, options = {}) {
      return new Query(async () => {
        const doc = await Doc._findOneNow(filter._id ? { _id: filter._id } : filter);
        if (!doc) return null;
        const updated = applyUpdate(doc.toObject(), update, options);
        Object.assign(doc, updated);
        await doc.save();
        return doc;
      });
    }

    static findByIdAndDelete(id) {
      return new Query(async () => {
        const doc = await Doc.findById(id);
        if (!doc) return null;
        await doc._row.destroy();
        return doc;
      });
    }

    static async countDocuments(filter = {}) {
      const docs = await Doc._allDocs();
      return docs.filter(d => matchesFilter(d.toObject(), filter)).length;
    }

    static async destroy() {
      return Row.destroy({ where: {}, truncate: true });
    }
  }

  Doc.Row = Row;
  return Doc;
}

module.exports = { createDocumentClass };
