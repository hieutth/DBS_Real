const { createDocumentClass } = require('./_mysqlModel');

module.exports = createDocumentClass('User', {
  role: 'user',
  cart: [],
  address: '',
  wishlist: [],
  isBlocked: false
});
