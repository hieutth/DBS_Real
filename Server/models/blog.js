const { createDocumentClass } = require('./_mysqlModel');

module.exports = createDocumentClass('Blog', {
  numberView: 0,
  isLiked: false,
  isDisliked: false,
  likes: [],
  disLikes: [],
  image: 'https://media.istockphoto.com/id/1396814518/vector/image-coming-soon-no-photo-no-thumbnail-image-available-vector-illustration.jpg?s=612x612&w=0&k=20&c=hnh2OZgQGhf0b46-J2z7aHbIWwq8HNlSDaNp2wn_iko=',
  author: 'Admin'
});
