# Backend - Beauty Skin AI

API viết bằng Node.js + Express, kết nối MySQL (MariaDB của XAMPP). Chạy ở cổng **5050**.

## 1. Import database

1. Mở XAMPP, Start **Apache** và **MySQL**.
2. Vào http://localhost/phpmyadmin, tạo database tên `beauty_shop` (collation `utf8mb4_general_ci`).
3. Chọn database `beauty_shop` → tab **Import** → chọn file `database/beauty_shop.sql` → **Import**.

## 2. Tạo file .env

Sao chép file mẫu rồi sửa nếu cần (máy dùng XAMPP mặc định thì để nguyên):

```powershell
Copy-Item .env.example .env
```

| Biến | Ý nghĩa | Mặc định |
|---|---|---|
| PORT | Cổng chạy server | 5050 |
| DB_HOST | Địa chỉ MySQL | localhost |
| DB_PORT | Cổng MySQL | 3306 |
| DB_USER | Tài khoản MySQL | root |
| DB_PASSWORD | Mật khẩu MySQL | (để trống) |
| DB_NAME | Tên database | beauty_shop |

> Không commit file `.env` lên git (đã được chặn trong `.gitignore`).

## 3. Cài đặt và chạy

```powershell
npm install
npm run dev     # chạy chế độ phát triển (nodemon tự khởi động lại khi sửa code)
npm start       # chạy bình thường
```

Server chạy tại http://localhost:5050

## API hiện có

| Phương thức | Đường dẫn | Mô tả |
|---|---|---|
| GET | `/api/health` | Kiểm tra server và kết nối database |
| GET | `/api/products` | Danh sách sản phẩm (kèm thương hiệu, danh mục, giá thấp nhất, tổng tồn kho) |
