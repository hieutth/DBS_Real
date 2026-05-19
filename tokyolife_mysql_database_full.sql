-- TokyoLife MySQL database for the converted Sequelize JSON-document backend
-- Import this file into phpMyAdmin / MySQL.
CREATE DATABASE IF NOT EXISTS `tokyolife` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `tokyolife`;
SET FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `bills`;
DROP TABLE IF EXISTS `blogs`;
DROP TABLE IF EXISTS `blogcategorys`;
DROP TABLE IF EXISTS `brands`;
DROP TABLE IF EXISTS `categorys`;
DROP TABLE IF EXISTS `coupons`;
DROP TABLE IF EXISTS `products`;
DROP TABLE IF EXISTS `users`;
SET FOREIGN_KEY_CHECKS=1;

CREATE TABLE `bills` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `blogs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `blogcategorys` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `brands` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `categorys` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `coupons` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `products` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `users` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (1, '{"_id": "1", "id": 1, "name": "Administrator", "email": "admin@gmail.com", "mobile": "0900000000", "password": "$2b$12$DA0devYTFuNx/c.n8X/D/uL1WMdf4JxGhQiMhtmaQ6wVk2giNbECa", "role": "admin", "cart": [], "address": "Hà Nội", "wishlist": [], "isBlocked": false}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
ALTER TABLE `users` AUTO_INCREMENT = 2;

INSERT INTO `categorys` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (1, '{"_id": "1", "id": 1, "title": "Áo nam", "productCount": 4}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
INSERT INTO `categorys` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (2, '{"_id": "2", "id": 2, "title": "Áo nữ", "productCount": 4}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
INSERT INTO `categorys` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (3, '{"_id": "3", "id": 3, "title": "Quần", "productCount": 4}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
INSERT INTO `categorys` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (4, '{"_id": "4", "id": 4, "title": "Phụ kiện", "productCount": 4}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
ALTER TABLE `categorys` AUTO_INCREMENT = 5;

INSERT INTO `brands` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (1, '{"_id": "1", "id": 1, "title": "TokyoLife"}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
INSERT INTO `brands` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (2, '{"_id": "2", "id": 2, "title": "Canifa"}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
INSERT INTO `brands` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (3, '{"_id": "3", "id": 3, "title": "Yody"}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
ALTER TABLE `brands` AUTO_INCREMENT = 4;

INSERT INTO `products` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (1, '{"_id": "1", "id": 1, "title": "Áo thun nam basic TokyoLife", "slug": "ao-thun-nam-basic-tokyolife", "description": "Áo thun nam chất cotton mềm, dễ phối đồ hằng ngày.", "price": 199000, "sale": 10, "category": {"_id": "1", "id": 1, "title": "Áo nam", "productCount": 4}, "numberView": 120, "images": ["https://picsum.photos/seed/tokyo-shirt-men-1/600/800", "https://picsum.photos/seed/tokyo-shirt-men-1/600/800?v=2"], "variants": [{"_id": "10", "size": "M", "color": "Đen", "quantity": 20}, {"_id": "11", "size": "L", "color": "Trắng", "quantity": 18}, {"_id": "12", "size": "XL", "color": "Xanh navy", "quantity": 12}], "rating": [], "isFlashSale": true, "totalRating": 0}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
INSERT INTO `products` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (2, '{"_id": "2", "id": 2, "title": "Áo polo nam phối cổ", "slug": "ao-polo-nam-phoi-co", "description": "Áo polo nam lịch sự, phù hợp đi học, đi làm và đi chơi.", "price": 299000, "sale": 15, "category": {"_id": "1", "id": 1, "title": "Áo nam", "productCount": 4}, "numberView": 98, "images": ["https://picsum.photos/seed/tokyo-polo-men/600/800", "https://picsum.photos/seed/tokyo-polo-men/600/800?v=2"], "variants": [{"_id": "20", "size": "M", "color": "Đen", "quantity": 20}, {"_id": "21", "size": "L", "color": "Trắng", "quantity": 18}, {"_id": "22", "size": "XL", "color": "Xanh navy", "quantity": 12}], "rating": [], "isFlashSale": false, "totalRating": 0}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
INSERT INTO `products` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (3, '{"_id": "3", "id": 3, "title": "Áo khoác gió nam", "slug": "ao-khoac-gio-nam", "description": "Áo khoác gió nhẹ, chống nắng và dễ mang theo.", "price": 459000, "sale": 20, "category": {"_id": "1", "id": 1, "title": "Áo nam", "productCount": 4}, "numberView": 160, "images": ["https://picsum.photos/seed/tokyo-jacket-men/600/800", "https://picsum.photos/seed/tokyo-jacket-men/600/800?v=2"], "variants": [{"_id": "30", "size": "M", "color": "Đen", "quantity": 20}, {"_id": "31", "size": "L", "color": "Trắng", "quantity": 18}, {"_id": "32", "size": "XL", "color": "Xanh navy", "quantity": 12}], "rating": [], "isFlashSale": true, "totalRating": 0}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
INSERT INTO `products` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (4, '{"_id": "4", "id": 4, "title": "Áo giữ nhiệt nam WarmMax", "slug": "ao-giu-nhiet-nam-warmmax", "description": "Áo giữ nhiệt nam co giãn, giữ ấm tốt.", "price": 249000, "sale": 5, "category": {"_id": "1", "id": 1, "title": "Áo nam", "productCount": 4}, "numberView": 75, "images": ["https://picsum.photos/seed/tokyo-warm-men/600/800", "https://picsum.photos/seed/tokyo-warm-men/600/800?v=2"], "variants": [{"_id": "40", "size": "M", "color": "Đen", "quantity": 20}, {"_id": "41", "size": "L", "color": "Trắng", "quantity": 18}, {"_id": "42", "size": "XL", "color": "Xanh navy", "quantity": 12}], "rating": [], "isFlashSale": false, "totalRating": 0}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
INSERT INTO `products` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (5, '{"_id": "5", "id": 5, "title": "Áo thun nữ basic TokyoLife", "slug": "ao-thun-nu-basic-tokyolife", "description": "Áo thun nữ form gọn, chất vải mềm thoáng.", "price": 189000, "sale": 10, "category": {"_id": "2", "id": 2, "title": "Áo nữ", "productCount": 4}, "numberView": 145, "images": ["https://picsum.photos/seed/tokyo-shirt-women-1/600/800", "https://picsum.photos/seed/tokyo-shirt-women-1/600/800?v=2"], "variants": [{"_id": "50", "size": "M", "color": "Đen", "quantity": 20}, {"_id": "51", "size": "L", "color": "Trắng", "quantity": 18}, {"_id": "52", "size": "XL", "color": "Xanh navy", "quantity": 12}], "rating": [], "isFlashSale": true, "totalRating": 0}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
INSERT INTO `products` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (6, '{"_id": "6", "id": 6, "title": "Áo sơ mi nữ công sở", "slug": "ao-so-mi-nu-cong-so", "description": "Áo sơ mi nữ thanh lịch, phù hợp môi trường học tập và văn phòng.", "price": 329000, "sale": 12, "category": {"_id": "2", "id": 2, "title": "Áo nữ", "productCount": 4}, "numberView": 91, "images": ["https://picsum.photos/seed/tokyo-shirt-women-2/600/800", "https://picsum.photos/seed/tokyo-shirt-women-2/600/800?v=2"], "variants": [{"_id": "60", "size": "M", "color": "Đen", "quantity": 20}, {"_id": "61", "size": "L", "color": "Trắng", "quantity": 18}, {"_id": "62", "size": "XL", "color": "Xanh navy", "quantity": 12}], "rating": [], "isFlashSale": false, "totalRating": 0}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
INSERT INTO `products` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (7, '{"_id": "7", "id": 7, "title": "Áo cardigan nữ nhẹ", "slug": "ao-cardigan-nu-nhe", "description": "Áo cardigan nữ dáng nhẹ, phối được nhiều phong cách.", "price": 399000, "sale": 18, "category": {"_id": "2", "id": 2, "title": "Áo nữ", "productCount": 4}, "numberView": 131, "images": ["https://picsum.photos/seed/tokyo-cardigan-women/600/800", "https://picsum.photos/seed/tokyo-cardigan-women/600/800?v=2"], "variants": [{"_id": "70", "size": "M", "color": "Đen", "quantity": 20}, {"_id": "71", "size": "L", "color": "Trắng", "quantity": 18}, {"_id": "72", "size": "XL", "color": "Xanh navy", "quantity": 12}], "rating": [], "isFlashSale": true, "totalRating": 0}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
INSERT INTO `products` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (8, '{"_id": "8", "id": 8, "title": "Áo giữ nhiệt nữ WarmMax", "slug": "ao-giu-nhiet-nu-warmmax", "description": "Áo giữ nhiệt nữ mềm mịn, mặc trong mùa lạnh.", "price": 239000, "sale": 0, "category": {"_id": "2", "id": 2, "title": "Áo nữ", "productCount": 4}, "numberView": 84, "images": ["https://picsum.photos/seed/tokyo-warm-women/600/800", "https://picsum.photos/seed/tokyo-warm-women/600/800?v=2"], "variants": [{"_id": "80", "size": "M", "color": "Đen", "quantity": 20}, {"_id": "81", "size": "L", "color": "Trắng", "quantity": 18}, {"_id": "82", "size": "XL", "color": "Xanh navy", "quantity": 12}], "rating": [], "isFlashSale": false, "totalRating": 0}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
INSERT INTO `products` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (9, '{"_id": "9", "id": 9, "title": "Quần jean nam slim", "slug": "quan-jean-nam-slim", "description": "Quần jean nam dáng slim, chất vải bền và dễ phối.", "price": 499000, "sale": 15, "category": {"_id": "3", "id": 3, "title": "Quần", "productCount": 4}, "numberView": 188, "images": ["https://picsum.photos/seed/tokyo-jeans-men/600/800", "https://picsum.photos/seed/tokyo-jeans-men/600/800?v=2"], "variants": [{"_id": "90", "size": "M", "color": "Đen", "quantity": 20}, {"_id": "91", "size": "L", "color": "Trắng", "quantity": 18}, {"_id": "92", "size": "XL", "color": "Xanh navy", "quantity": 12}], "rating": [], "isFlashSale": true, "totalRating": 0}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
INSERT INTO `products` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (10, '{"_id": "10", "id": 10, "title": "Quần kaki nam basic", "slug": "quan-kaki-nam-basic", "description": "Quần kaki nam basic, phù hợp đi học và đi làm.", "price": 429000, "sale": 8, "category": {"_id": "3", "id": 3, "title": "Quần", "productCount": 4}, "numberView": 102, "images": ["https://picsum.photos/seed/tokyo-kaki-men/600/800", "https://picsum.photos/seed/tokyo-kaki-men/600/800?v=2"], "variants": [{"_id": "100", "size": "M", "color": "Đen", "quantity": 20}, {"_id": "101", "size": "L", "color": "Trắng", "quantity": 18}, {"_id": "102", "size": "XL", "color": "Xanh navy", "quantity": 12}], "rating": [], "isFlashSale": false, "totalRating": 0}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
INSERT INTO `products` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (11, '{"_id": "11", "id": 11, "title": "Quần short nữ thể thao", "slug": "quan-short-nu-the-thao", "description": "Quần short nữ nhẹ, thoải mái khi vận động.", "price": 219000, "sale": 5, "category": {"_id": "3", "id": 3, "title": "Quần", "productCount": 4}, "numberView": 116, "images": ["https://picsum.photos/seed/tokyo-short-women/600/800", "https://picsum.photos/seed/tokyo-short-women/600/800?v=2"], "variants": [{"_id": "110", "size": "M", "color": "Đen", "quantity": 20}, {"_id": "111", "size": "L", "color": "Trắng", "quantity": 18}, {"_id": "112", "size": "XL", "color": "Xanh navy", "quantity": 12}], "rating": [], "isFlashSale": true, "totalRating": 0}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
INSERT INTO `products` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (12, '{"_id": "12", "id": 12, "title": "Quần jogger unisex", "slug": "quan-jogger-unisex", "description": "Quần jogger unisex năng động, chất liệu co giãn.", "price": 359000, "sale": 10, "category": {"_id": "3", "id": 3, "title": "Quần", "productCount": 4}, "numberView": 147, "images": ["https://picsum.photos/seed/tokyo-jogger/600/800", "https://picsum.photos/seed/tokyo-jogger/600/800?v=2"], "variants": [{"_id": "120", "size": "M", "color": "Đen", "quantity": 20}, {"_id": "121", "size": "L", "color": "Trắng", "quantity": 18}, {"_id": "122", "size": "XL", "color": "Xanh navy", "quantity": 12}], "rating": [], "isFlashSale": false, "totalRating": 0}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
INSERT INTO `products` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (13, '{"_id": "13", "id": 13, "title": "Balo thời trang TokyoLife", "slug": "balo-thoi-trang-tokyolife", "description": "Balo thời trang nhiều ngăn, phù hợp đi học và đi làm.", "price": 399000, "sale": 15, "category": {"_id": "4", "id": 4, "title": "Phụ kiện", "productCount": 4}, "numberView": 155, "images": ["https://picsum.photos/seed/tokyo-backpack/600/800", "https://picsum.photos/seed/tokyo-backpack/600/800?v=2"], "variants": [{"_id": "130", "size": "M", "color": "Đen", "quantity": 20}, {"_id": "131", "size": "L", "color": "Trắng", "quantity": 18}, {"_id": "132", "size": "XL", "color": "Xanh navy", "quantity": 12}], "rating": [], "isFlashSale": true, "totalRating": 0}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
INSERT INTO `products` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (14, '{"_id": "14", "id": 14, "title": "Túi đeo chéo mini", "slug": "tui-deo-cheo-mini", "description": "Túi đeo chéo nhỏ gọn, tiện mang vật dụng cá nhân.", "price": 259000, "sale": 10, "category": {"_id": "4", "id": 4, "title": "Phụ kiện", "productCount": 4}, "numberView": 87, "images": ["https://picsum.photos/seed/tokyo-bag/600/800", "https://picsum.photos/seed/tokyo-bag/600/800?v=2"], "variants": [{"_id": "140", "size": "M", "color": "Đen", "quantity": 20}, {"_id": "141", "size": "L", "color": "Trắng", "quantity": 18}, {"_id": "142", "size": "XL", "color": "Xanh navy", "quantity": 12}], "rating": [], "isFlashSale": false, "totalRating": 0}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
INSERT INTO `products` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (15, '{"_id": "15", "id": 15, "title": "Mũ lưỡi trai TokyoLife", "slug": "mu-luoi-trai-tokyolife", "description": "Mũ lưỡi trai basic, che nắng tốt.", "price": 159000, "sale": 0, "category": {"_id": "4", "id": 4, "title": "Phụ kiện", "productCount": 4}, "numberView": 63, "images": ["https://picsum.photos/seed/tokyo-cap/600/800", "https://picsum.photos/seed/tokyo-cap/600/800?v=2"], "variants": [{"_id": "150", "size": "M", "color": "Đen", "quantity": 20}, {"_id": "151", "size": "L", "color": "Trắng", "quantity": 18}, {"_id": "152", "size": "XL", "color": "Xanh navy", "quantity": 12}], "rating": [], "isFlashSale": false, "totalRating": 0}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
INSERT INTO `products` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (16, '{"_id": "16", "id": 16, "title": "Tất cổ ngắn combo 3 đôi", "slug": "tat-co-ngan-combo-3-doi", "description": "Combo tất cổ ngắn mềm, thấm hút tốt.", "price": 99000, "sale": 0, "category": {"_id": "4", "id": 4, "title": "Phụ kiện", "productCount": 4}, "numberView": 200, "images": ["https://picsum.photos/seed/tokyo-socks/600/800", "https://picsum.photos/seed/tokyo-socks/600/800?v=2"], "variants": [{"_id": "160", "size": "M", "color": "Đen", "quantity": 20}, {"_id": "161", "size": "L", "color": "Trắng", "quantity": 18}, {"_id": "162", "size": "XL", "color": "Xanh navy", "quantity": 12}], "rating": [], "isFlashSale": true, "totalRating": 0}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
ALTER TABLE `products` AUTO_INCREMENT = 17;

INSERT INTO `coupons` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (1, '{"_id": "1", "id": 1, "name": "SALE10", "discount": "10", "expiry": "2026-12-31T00:00:00.000Z"}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
INSERT INTO `coupons` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (2, '{"_id": "2", "id": 2, "name": "TOKYO20", "discount": "20", "expiry": "2026-12-31T00:00:00.000Z"}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
ALTER TABLE `coupons` AUTO_INCREMENT = 3;

INSERT INTO `blogcategorys` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (1, '{"_id": "1", "id": 1, "title": "Thời trang"}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
INSERT INTO `blogcategorys` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (2, '{"_id": "2", "id": 2, "title": "Khuyến mãi"}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
ALTER TABLE `blogcategorys` AUTO_INCREMENT = 3;

INSERT INTO `blogs` (`id`, `data`, `createdAt`, `updatedAt`) VALUES (1, '{"_id": "1", "id": 1, "title": "Gợi ý phối đồ basic hằng ngày", "description": "Một số cách phối áo thun, quần jean và phụ kiện đơn giản cho học sinh, sinh viên.", "category": "Thời trang", "numberView": 25, "isLiked": false, "isDisliked": false, "likes": [], "disLikes": [], "image": "https://picsum.photos/seed/tokyo-blog-fashion/900/500", "author": "Admin"}', '2026-05-19 00:00:00', '2026-05-19 00:00:00');
ALTER TABLE `blogs` AUTO_INCREMENT = 2;
