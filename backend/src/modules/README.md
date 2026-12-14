# Modules (backend)

Backend được chia **theo chức năng**. Mỗi chức năng là một thư mục trong `src/modules/`, trùng tên với thư mục trong `frontend/src/features/`.

## Mỗi module có cùng một cấu trúc

Ví dụ module `carts` (giỏ hàng):

```
carts/
├── carts.routes.js          1. Khai báo đường dẫn: URL nào gọi hàm nào
├── controllers/
│   └── carts.controller.js  2. Nhận yêu cầu, kiểm tra dữ liệu, gọi service, trả kết quả
├── services/
│   └── carts.service.js     3. Viết câu SQL, xử lý dữ liệu
└── dto/
    └── carts.dto.js         4. DTO: mô tả và kiểm tra dữ liệu gửi lên (thiếu / sai thì báo lỗi)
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

Ví dụ làm `GET /api/carts` (lấy giỏ hàng):

1. **service** – viết hàm truy vấn trong `services/carts.service.js`:
   ```js
   exports.getCartByCustomer = async (customerId) => {
     const [rows] = await db.query('SELECT ... WHERE CustomerId = ?', [customerId]);
     return rows;
   };
   ```
2. **controller** – viết hàm nhận yêu cầu trong `controllers/carts.controller.js`, gọi service, trả `res.json(...)`. Nếu yêu cầu có gửi dữ liệu thì kiểm tra bằng hàm trong `dto/carts.dto.js` trước.
3. **routes** – trong `carts.routes.js`, bỏ dấu `//` ở dòng `router.get('/', controller.getCart);` (và dòng `require` controller ở trên).
4. Chạy thử bằng trình duyệt hoặc Postman.

Không cần sửa `app.js`: cả 12 module đã được gắn sẵn.

## Quy tắc chung

- Câu SQL **luôn dùng tham số `?`**, không nối chuỗi (tránh lỗi bảo mật SQL injection).
- API phía khách **không bao giờ trả `CostPrice`** (giá nhập).
- Comment viết tiếng Việt không dấu.

## Danh sách module

| Module | Đường dẫn | Chức năng | Giai đoạn |
|---|---|---|---|
| `products` | `/api/products` | Danh sách, chi tiết sản phẩm | 2 (đã có GET /api/products) |
| `categories` | `/api/categories` | Danh mục, loại sản phẩm, thương hiệu | 2 |
| `auth` | `/api/auth` | Đăng ký, đăng nhập (khách và nhân viên), lấy người đang đăng nhập | 3 |
| `account` | `/api/account` | Hồ sơ khách hàng: xem, sửa thông tin | 3 |
| `carts` | `/api/carts` | Giỏ hàng: thêm, sửa số lượng, xóa | 4 |
| `orders` | `/api/orders` | Đặt hàng, xem đơn, hủy đơn | 4 |
| `payments` | `/api/payments` | Thanh toán online (VNPay): tạo link, nhận kết quả (IPN), đối soát | 4 |
| `reviews` | `/api/reviews` | Đánh giá sản phẩm đã mua | 4 |
| `inventory` | `/api/inventory` | Kho: tồn kho, nhập / xuất kho, lịch sử kho | 5 |
| `consultations` | `/api/consultations` | Phiếu tư vấn: khách gửi, nhân viên tư vấn trả lời | 5 |
| `admin` | `/api/admin` | Khu quản trị: tổng quan, sản phẩm, đơn hàng, khách hàng, đánh giá, nhân viên, phân quyền | 5 |
| `skin-analysis` | `/api/skin-analysis` | Phân tích da, phát hiện mụn (gọi sang ai-service), gợi ý sản phẩm | 6 |

Danh sách đường dẫn dự kiến của từng module được ghi sẵn (dạng comment) trong file `<ten>.routes.js` của module đó.

**Quy ước tên:** tên module dùng **số nhiều** (`products`, `carts`, `orders`...).

Các **ngoại lệ có chủ đích** (đã thống nhất, không đổi sang số nhiều):

| Module | Lý do giữ nguyên |
|---|---|
| `account` | Là "tài khoản của tôi" (hồ sơ của khách đang đăng nhập). Đặt `accounts` dễ hiểu nhầm thành danh sách mọi tài khoản |
| `auth` | Viết tắt của authentication, không có dạng số nhiều |
| `admin` | Là một khu vực (khu quản trị), không phải một loại dữ liệu |
| `inventory` | Danh từ không đếm được (kho hàng) |
| `skin-analysis` | Tên chức năng (phân tích da), giữ đúng tên đã đặt |

## Thư mục dùng chung (ngoài modules)

- `src/config/` – `db.js` (kết nối database), `env.js` (gom biến môi trường – chưa làm)
- `src/middlewares/` – đang là khung, chỉ cho qua:
  - `auth.js` – `verifyToken`, `requireCustomer`, `requireStaff`
  - `permission.js` – `requirePermission('ma.quyen')`
  - `errorHandler.js` – bắt lỗi chung (chưa gắn vào `app.js`)
  - `upload.js` – `uploadProductImage`, `uploadSkinImage`
- `src/utils/` – hàm tiện ích dùng chung
