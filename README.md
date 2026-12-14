# Beauty Skin AI

Website bán mỹ phẩm kết hợp AI phát hiện mụn từ ảnh khuôn mặt.

## Cấu trúc thư mục

Dự án chia **theo chức năng**: mỗi chức năng có một module ở backend (`backend/src/modules/`) và một feature **cùng tên** ở frontend (`frontend/src/features/`).

```
beauty-skin-ai/
├── backend/                     # API (Node.js + Express + MySQL) - cổng 5050
│   ├── server.js                # điểm khởi động: đọc .env, chạy server
│   ├── database/beauty_shop.sql # file SQL tạo database (26 bảng)
│   ├── scripts/                 # script tiện ích (vd: tạo tài khoản Admin)
│   ├── uploads/                 # ảnh upload (không đưa lên git)
│   └── src/
│       ├── app.js               # tạo app Express, gắn các module vào /api
│       ├── config/db.js         # kết nối MySQL
│       ├── middlewares/         # xác thực, phân quyền, bắt lỗi, upload
│       ├── utils/               # hàm tiện ích dùng chung
│       └── modules/             # mỗi chức năng 1 thư mục (xem modules/README.md)
│           ├── products/        # sản phẩm (đã có GET /api/products)
│           ├── auth/  account/  cart/  orders/  reviews/  admin/  ai/
│
├── frontend/                    # Giao diện web (React + Vite) - cổng 5180
│   └── src/
│       ├── main.jsx, App.jsx
│       ├── router/AppRouter.jsx # khai báo tất cả đường dẫn
│       ├── layouts/             # ShopLayout (cửa hàng), AdminLayout (quản trị)
│       ├── components/          # thành phần dùng chung
│       ├── context/             # trạng thái đăng nhập
│       ├── services/api.js      # địa chỉ API dùng chung
│       ├── styles/global.css    # màu, font, style chung
│       └── features/            # mỗi chức năng 1 thư mục (xem features/README.md)
│           ├── home/  products/  auth/  account/  cart/  orders/  reviews/  admin/  ai/
│
└── ai-service/                  # Dịch vụ AI phát hiện mụn (Python + YOLO + FastAPI)
```

Chi tiết: [backend/src/modules/README.md](backend/src/modules/README.md), [frontend/src/features/README.md](frontend/src/features/README.md).

## Database

Database `beauty_shop` gồm **26 bảng**, chia theo nhóm:

| Nhóm | Bảng |
|---|---|
| Sản phẩm | `products`, `productvariants`, `productingredients`, `categories`, `types`, `brands` |
| Khách hàng | `customers`, `skinprofiles` |
| Giỏ hàng, đơn hàng | `carts`, `cartitems`, `orders`, `orderdetails`, `orderstatushistory` |
| Khuyến mãi | `promotions`, `promotionproducts` |
| Đánh giá | `productreviews` |
| Nhân viên, phân quyền | `staff`, `roles`, `permissions`, `rolepermissions` |
| Kho | `inventorylogs` |
| AI phân tích da | `skinanalyses`, `detectedlesions`, `productrecommendations` |
| Hệ thống | `activitylogs`, `notifications` |

Phân quyền: 4 vai trò (Admin, Sales, Warehouse, Consultant) và 24 quyền chi tiết.

## Công nghệ

| Phần | Công nghệ |
|---|---|
| frontend | React, Vite, React Router |
| backend | Node.js, Express, mysql2, dotenv, cors |
| database | MySQL (MariaDB của XAMPP), database `beauty_shop` |
| ai-service | Python 3.11, Ultralytics YOLO, FastAPI, Uvicorn |

## Thứ tự chạy

1. **XAMPP**: mở XAMPP Control Panel, bấm Start cho **MySQL**.
2. **backend** (cổng 5050): xem [backend/README.md](backend/README.md)
   ```powershell
   cd backend
   npm run dev
   ```
3. **frontend** (cổng 5180): xem [frontend/README.md](frontend/README.md)
   ```powershell
   cd frontend
   npm run dev
   ```
4. Mở trình duyệt tại http://localhost:5180

Phần AI: xem [ai-service/README.md](ai-service/README.md).
