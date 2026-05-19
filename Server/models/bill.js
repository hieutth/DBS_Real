const { createDocumentClass } = require('./_mysqlModel');

module.exports = createDocumentClass('Bill', {
  items: [],
  discount: 0,
  note: '',
  status: 'Chờ Xác Nhận'
});
