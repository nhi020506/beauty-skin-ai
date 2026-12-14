# Features (frontend)

Frontend được chia **theo chức năng**. Mỗi chức năng là một thư mục trong `src/features/`, trùng tên với module trong `backend/src/modules/`.

## Mỗi feature gồm

| File | Nhiệm vụ |
|---|---|
| `<Ten>Page.jsx` | Các trang của chức năng đó (được khai báo đường dẫn trong `src/router/AppRouter.jsx`) |
| `<ten>.api.js` | Các hàm gọi API của module **cùng tên** ở backend, dùng `API_URL` từ `src/services/api.js` |

Ví dụ: `features/products/products.api.js` gọi `GET /api/products`, do `backend/src/modules/products/` xử lý.

**Quy ước đặt trang:**
- Trang **phía khách** nằm trong feature của chức năng đó (vd `carts/CartPage.jsx`).
- Trang **quản trị** (`/admin/...`) nằm chung trong `features/admin/`, để dễ tìm toàn bộ khu quản trị ở một chỗ. Các trang này gọi API qua file `*.api.js` của feature tương ứng (vd trang Lịch sử kho dùng `inventory/inventory.api.js`).
- Vì vậy, chức năng **chỉ dành cho nhân viên** thì feature tương ứng **chỉ chứa file api, không có trang**. Đây là quy ước có chủ đích, không phải thiếu. Ví dụ `features/inventory/` chỉ có `inventory.api.js`; trang Tồn kho (`admin/InventoryPage.jsx`) và Lịch sử kho (`admin/InventoryHistoryPage.jsx`) nằm trong `features/admin/`.

## Danh sách feature

| Feature | Trang phía khách | Gọi API module |
|---|---|---|
| `home` | HomePage (`/`) | dùng lại `products.api.js` |
| `products` | ProductListPage (`/products`), ProductDetailPage (`/products/:id`) | `products` |
| `categories` | CategoryProductsPage (`/categories/:id`) | `categories` |
| `auth` | LoginPage (`/login`), AdminLoginPage (`/admin/login`) | `auth` |
| `account` | AccountPage (`/account`) | `account` |
| `carts` | CartPage (`/cart`), CheckoutPage (`/checkout`) | `carts` |
| `orders` | OrdersPage (`/orders`) | `orders` |
| `payments` | PaymentResultPage (`/payment/result`) | `payments` |
| `reviews` | ReviewFormPage (`/orders/:id/review`) | `reviews` |
| `consultations` | ConsultationRequestPage (`/consultation`) | `consultations` |
| `skin-analysis` | SkinAnalysisPage (`/skin-analysis`) | `skin-analysis` |
| `inventory` | (không có trang khách, chỉ có `inventory.api.js` cho trang quản trị) | `inventory` |
| `admin` | Trang quản trị (`/admin/...`): DashboardPage, ProductsPage, ProductFormPage, CategoriesPage, InventoryPage, InventoryHistoryPage, AdminOrdersPage, CustomersPage, ReviewsPage, PromotionsPage, ConsultationsPage, StaffPage, RolesPage | `admin` và các module liên quan |

## Thư mục dùng chung (ngoài features)

- `components/` – thành phần dùng ở nhiều nơi: ProductCard, ProtectedRoute, AdminRoute, NotFoundPage
- `layouts/` – khung trang: ShopLayout (cửa hàng), AdminLayout (quản trị)
- `router/` – khai báo tất cả đường dẫn
- `context/` – trạng thái đăng nhập (AuthContext)
- `services/api.js` – địa chỉ API (đọc từ biến `VITE_API_URL` trong `.env`, mặc định `http://localhost:5050/api`)
- `styles/global.css` – biến màu, font, style chung
- `assets/` – ảnh, icon (vd ảnh trang đăng nhập quản trị)
