# Modules (backend)

Backend được chia **theo chức năng**. Mỗi chức năng là một thư mục trong `src/modules/`, trùng tên với thư mục trong `frontend/src/features/`.

## Mỗi module có cùng một cấu trúc

Ví dụ module `cart` (giỏ hàng):

```
cart/
├── cart.routes.js           1. Khai báo đường dẫn: URL nào gọi hàm nào
├── controllers/
│   └── cart.controller.js   2. Nhận yêu cầu, kiểm tra dữ liệu, gọi service, trả kết quả
├── services/
│   └── cart.service.js      3. Viết câu SQL, xử lý dữ liệu
└── dto/
    └── cart.dto.js          4. DTO: mô tả và kiểm tra dữ liệu gửi lên (thiếu / sai thì báo lỗi)
```

Khi module lớn lên thì **thêm file vào đúng thư mục**, không dồn hết vào một file. Ví dụ module `admin`:

```
admin/controllers/  dashboard.controller.js  product.controller.js  order.controller.js ...
admin/services/     dashboard.service.js     product.service.js     order.service.js ...
admin/dto/          product.dto.js           staff.dto.js ...
```

Một yêu cầu đi qua các file theo thứ tự:

```
Frontend gọi  GET /api/products
      │
      ▼
app.js                               → /api/products thuộc module products
      ▼
products/products.routes.js          → GET /  gọi  controller.list
      ▼
products/controllers/products.controller.js → gọi service.getProducts(), trả JSON
      ▼
products/services/products.service.js       → chạy câu SQL trên database
```

Đường dẫn `require` giữa các file:

| Từ file | Require | Viết là |
|---|---|---|
| `<ten>.routes.js` | controller | `require('./controllers/<ten>.controller')` |
| `controllers/<ten>.controller.js` | service, dto | `require('../services/<ten>.service')`, `require('../dto/<ten>.dto')` |
| `services/<ten>.service.js` | database | `require('../../../config/db')` |

> **Mẫu để làm theo:** module `products` đã chạy thật (GET /api/products). Khi viết module khác, mở `products` ra xem rồi làm giống vậy.

## Thêm 1 API mới: 4 bước

Ví dụ làm `GET /api/cart` (lấy giỏ hàng):

1. **service** – viết hàm truy vấn trong `services/cart.service.js`:
   ```js
   exports.getCartByCustomer = async (customerId) => {
     const [rows] = await db.query('SELECT ... WHERE CustomerId = ?', [customerId]);
     return rows;
   };
   ```
2. **controller** – viết hàm nhận yêu cầu trong `controllers/cart.controller.js`, gọi service, trả `res.json(...)`. Nếu yêu cầu có gửi dữ liệu thì kiểm tra bằng hàm trong `dto/cart.dto.js` trước.
3. **routes** – trong `cart.routes.js`, bỏ dấu `//` ở dòng `router.get('/', controller.getCart);` (và dòng `require` controller ở trên).
4. Chạy thử bằng trình duyệt hoặc Postman.

Không cần sửa `app.js`: cả 8 module đã được gắn sẵn.

## Quy tắc chung

- Câu SQL **luôn dùng tham số `?`**, không nối chuỗi (tránh lỗi bảo mật SQL injection).
- API phía khách **không bao giờ trả `CostPrice`** (giá nhập).
- Comment viết tiếng Việt không dấu.

## Danh sách module

| Module | Đường dẫn | Chức năng | Giai đoạn |
|---|---|---|---|
| `products` | `/api/products` | Danh sách, chi tiết sản phẩm, danh mục, thương hiệu | 2 (đã có GET /api/products) |
| `auth` | `/api/auth` | Đăng ký, đăng nhập (khách và nhân viên), lấy người đang đăng nhập | 3 |
| `account` | `/api/account` | Hồ sơ khách hàng: xem, sửa thông tin | 3 |
| `cart` | `/api/cart` | Giỏ hàng: thêm, sửa số lượng, xóa | 4 |
| `orders` | `/api/orders` | Đặt hàng, xem đơn, hủy đơn | 4 |
| `reviews` | `/api/reviews` | Đánh giá sản phẩm đã mua | 4 |
| `admin` | `/api/admin` | Khu quản trị: tổng quan, sản phẩm, kho, đơn hàng, khách hàng, đánh giá, nhân viên, phân quyền | 5 |
| `ai` | `/api/ai` | Phân tích da, phát hiện mụn (gọi sang ai-service) | 6 |

Danh sách đường dẫn dự kiến của từng module được ghi sẵn (dạng comment) trong file `<ten>.routes.js` của module đó.

## Thư mục dùng chung (ngoài modules)

- `src/config/` – cấu hình (kết nối database `db.js`)
- `src/middlewares/` – xác thực đăng nhập, kiểm tra quyền, bắt lỗi, upload ảnh
- `src/utils/` – hàm tiện ích dùng chung
