# TokyoLife MySQL Edition

Bản này đã được sửa để backend dùng MySQL Server qua Sequelize thay cho MongoDB/Mongoose.

## Cách chạy nhanh với XAMPP

1. Mở XAMPP và Start MySQL.
2. Vào phpMyAdmin tạo database:

```sql
CREATE DATABASE tokyolife CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

3. Vào thư mục Server:

```bash
cd Server
npm install
npm run createAdmin
npm start
```

4. Tài khoản admin mặc định:

```txt
email: admin@gmail.com
password: 123456
```

## File đã sửa chính

- Server/configs/ConnectDB.js
- Server/configs/CreateAdmin.js
- Server/server.js
- Server/package.json
- Server/.env.example
- Server/.env
- Server/models/*.js

## Lưu ý

Để tránh phải viết lại toàn bộ controller, bản này dùng lớp tương thích Mongoose trên nền Sequelize/MySQL.
Dữ liệu document được lưu trong các bảng MySQL dạng cột JSON/TEXT.

Nếu muốn chuẩn hóa database thành nhiều bảng quan hệ đầy đủ, cần rewrite controller sâu hơn.
