# Yêu cầu hệ thống

---

## 1. PHP ≥ 8.1 và bật đúng extension

### Kiểm tra phiên bản PHP

Mở CMD:

```bash
php -v
```

Nếu báo không tìm thấy hoặc phiên bản < 8.1 → bạn cần cài XAMPP mới (8.2 hoặc 8.1).

### Bật extension trong php.ini

Mở file:

```
C:\xampp\php\php.ini
```

Tìm và bỏ dấu “;” trước các dòng sau (nếu chưa bật):

```
extension=openssl
extension=pdo_mysql
extension=mbstring
extension=tokenizer
extension=xml
extension=ctype
extension=json
extension=bcmath
extension=fileinfo
```

Sau đó **Restart Apache** trong XAMPP.

### Kiểm tra lại

Tạo file `info.php` trong `htdocs`:

```php
<?php phpinfo();
```

Truy cập:
`http://localhost/info.php`

---

## 2. Cài Composer 2.6+

Keyword: **composer setup windows**, **composer path env**

Tải từ trang chính thức:
[https://getcomposer.org/Composer-Setup.exe](https://getcomposer.org/Composer-Setup.exe)

Sau khi cài:

```bash
composer -V
```

Kiểm tra có phải >= 2.6 không.

Nếu composer chưa nhận PHP đúng, thiết lập đường dẫn:

```
C:\xampp\php\php.exe
```

---

## 3. Cài Node.js 18+ và npm

Keyword: **nodejs lts download**, **npm version check**

Tải từ:
[https://nodejs.org/en/download/prebuilt-installer](https://nodejs.org/en/download/prebuilt-installer)

Kiểm tra sau khi cài:

```bash
node -v
npm -v
```

Yêu cầu Node ≥ 18.

---

## 4. MySQL/MariaDB 10.4+

XAMPP dùng MariaDB. Kiểm tra bằng CMD:

```bash
mysql -V
```

Nếu ≥ 10.4 thì ổn.

Nếu cũ quá → bạn phải nâng cấp XAMPP bản mới hơn (vì MariaDB đi kèm XAMPP).

---

# 🎯 Kết luận nhanh

Bạn cần đảm bảo trên máy có:

• XAMPP PHP >= 8.1 → bật đầy đủ extension
• Composer 2.6+
• Node.js 18+
• MariaDB >= 10.4 (tích hợp trong XAMPP mới)
• git + npm + php-cli trong PATH


# Hướng dẫn cài đặt chi tiết

## 1. Yêu cầu hệ thống
- PHP >= 8.1 kèm các extension: `openssl`, `pdo_mysql`, `mbstring`, `tokenizer`, `xml`, `ctype`, `json`, `bcmath`, `fileinfo`.
- Composer 2.6+
- Node.js 18+ và npm
- MySQL/MariaDB 10.4+ hoặc tương đương
- Tiện ích `git`, `npm`, `php-cli`

## 2. Clone dự án
```bash
git clone <repo-url> VanPhongPhamLaravel
cd VanPhongPhamLaravel
```

## 3. Thiết lập môi trường
1. Tạo file cấu hình:
   ```bash
   cp .env.example .env
   ```
2. Cập nhật các biến trong `.env`:
   - `APP_NAME`, `APP_URL`
   - `DB_DATABASE`, `DB_USERNAME`, `DB_PASSWORD`
   - `FILESYSTEM_DISK=public`

## 4. Cài đặt phụ thuộc PHP & JS
```bash
composer install
npm install
```

## 5. Generate key & build assets
```bash
php artisan key:generate
npm run build   # hoặc npm run dev khi phát triển
```
## Phân quyền
```bash
rm -f public/storage
sudo chown -R www:www storage bootstrap/cache
sudo chmod -R 775 storage bootstrap/cache


php artisan config:clear
php artisan cache:clear
php artisan view:clear
php artisan route:clear

```

## 6. Chạy migration & seed dữ liệu
```bash
php artisan migrate --seed

php artisan storage:link
```
Seeder sẽ tạo:
- Admin mặc định: `admin@gmail.com` / `123456`
- 3 cấp danh mục sản phẩm, danh mục bài viết
- Thương hiệu, sản phẩm, bài viết mẫu, banner, đơn hàng demo
- Bình luận mẫu để kiểm thử chức năng duyệt

## 7. Khởi động ứng dụng
```bash
php artisan serve
```
Truy cập: `http://127.0.0.1:8000`

## 8. Chạy queue / schedule (tùy chọn)
Nếu cần xử lý queue:
```bash
php artisan queue:work
```

## 9. Tài khoản mẫu
| Vai trò | Email                 | Mật khẩu  |
|---------|----------------------|-----------|
| Admin   | admin@gmail.com  | 123456  |
| User    | Ngẫu nhiên (factory) | 12345678 (theo factory) |

> Lưu ý: cập nhật `.env` để cấu hình mail/SMS nếu muốn gửi thông báo thực tế.
