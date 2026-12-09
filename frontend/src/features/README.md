# Features (frontend)

Frontend được chia **theo chức năng**. Mỗi chức năng là một thư mục trong `src/features/`, trùng tên với module trong `backend/src/modules/`.

## Mỗi feature gồm

| File | Nhiệm vụ |
|---|---|
| `<Ten>Page.jsx` | Các trang của chức năng đó (được khai báo đường dẫn trong `src/router/AppRouter.jsx`) |
| `<ten>.api.js` | Các hàm gọi API của module **cùng tên** ở backend, dùng `API_URL` từ `src/services/api.js` |

Ví dụ: `features/products/products.api.js` gọi `GET /api/products`, do `backend/src/modules/products/` xử lý.

## Danh sách feature

| Feature | Trang | Gọi API module |
|---|---|---|
| `home` | HomePage (`/`) | dùng lại `products.api.js` |
| `products` | ProductListPage (`/products`), ProductDetailPage (`/products/:id`) | `products` |
| `auth` | LoginPage (`/login`), AdminLoginPage (`/admin/login`) | `auth` |
| `account` | AccountPage (`/account`) | `account` |
| `cart` | CartPage (`/cart`), CheckoutPage (`/checkout`) | `cart` |
| `orders` | OrdersPage (`/orders`) | `orders` |
| `reviews` | (chưa có trang riêng, đánh giá hiện trong chi tiết sản phẩm) | `reviews` |
| `admin` | DashboardPage, ProductsPage, ProductFormPage, InventoryPage, AdminOrdersPage, CustomersPage, ReviewsPage, StaffPage, RolesPage (`/admin/...`) | `admin` |
| `ai` | (làm sau: phân tích da, phát hiện mụn) | `ai` |

## Thư mục dùng chung (ngoài features)

- `components/` – thành phần dùng ở nhiều nơi: ProductCard, ProtectedRoute, AdminRoute, NotFoundPage
- `layouts/` – khung trang: ShopLayout (cửa hàng), AdminLayout (quản trị)
- `router/` – khai báo tất cả đường dẫn
- `context/` – trạng thái đăng nhập (AuthContext)
- `services/api.js` – địa chỉ API và hàm gọi chung
- `styles/global.css` – biến màu, font, style chung
