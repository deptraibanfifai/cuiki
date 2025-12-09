# Văn Phòng Phẩm Laravel

Ứng dụng Laravel 10+ gồm public site và trang quản trị. Yêu cầu chi tiết nằm trong [spec.md](spec.md). Hướng dẫn cài đặt chi tiết ở [INSTALL.md](INSTALL.md).

## Yêu cầu
- PHP >= 8.1
- Composer
- Node.js 18+
- MySQL/MariaDB

## Cài đặt nhanh
Xem [INSTALL.md](INSTALL.md) để biết đầy đủ từng bước. Tóm tắt:
```bash
cp .env.example .env
composer install
php artisan key:generate
npm install && npm run build
php artisan migrate --seed
php artisan storage:link
php artisan serve
```
Truy cập `http://127.0.0.1:8000`.

Tài khoản admin mẫu: `admin@gmail.com` / `123456`.
