const { createDocumentClass } = require('./_mysqlModel');

module.exports = createDocumentClass('Product', {
  sale: 0,
  numberView: 0,
  images: [],
  variants: [],
  rating: [],
  isFlashSale: false,
  totalRating: 0
});
