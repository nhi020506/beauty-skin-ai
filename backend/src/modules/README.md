# Modules (backend)

Backend được chia **theo chức năng**. Mỗi chức năng là một thư mục trong `src/modules/`, trùng tên với thư mục trong `frontend/src/features/`.

## Mỗi module gồm 3 file

| File | Nhiệm vụ |
|---|---|
| `<ten>.routes.js` | Khai báo đường dẫn (URL, phương thức) và gắn middleware |
| `<ten>.controller.js` | Nhận yêu cầu, kiểm tra dữ liệu gửi lên, gọi service, trả kết quả |
| `<ten>.service.js` | Viết câu SQL (luôn dùng tham số `?`), xử lý dữ liệu |

Luồng xử lý: **routes → controller → service → database**.

Sau khi tạo module mới, gắn nó vào `src/app.js`, ví dụ:

```js
app.use('/api/cart', require('./modules/cart/cart.routes'));
```

## Danh sách module

| Module | Chức năng | Trạng thái |
|---|---|---|
| `products` | Danh sách sản phẩm, chi tiết sản phẩm, danh mục, thương hiệu | Đã có GET /api/products |
| `auth` | Đăng ký, đăng nhập (khách và nhân viên), lấy thông tin người đang đăng nhập | Chưa làm |
| `account` | Hồ sơ khách hàng: xem, sửa thông tin cá nhân | Chưa làm |
| `cart` | Giỏ hàng: thêm, sửa số lượng, xóa | Chưa làm |
| `orders` | Đặt hàng, xem đơn, hủy đơn của khách | Chưa làm |
| `reviews` | Khách đánh giá sản phẩm đã mua | Chưa làm |
| `admin` | Khu quản trị: tổng quan, sản phẩm, kho, đơn hàng, khách hàng, đánh giá, khuyến mãi, nhân viên, phân quyền | Chưa làm |
| `ai` | Phân tích da, phát hiện mụn (gọi sang ai-service) | Làm sau |

## Thư mục dùng chung

- `src/config/` – cấu hình (kết nối database `db.js`)
- `src/middlewares/` – xác thực, phân quyền, bắt lỗi, upload ảnh
- `src/utils/` – hàm tiện ích dùng chung
