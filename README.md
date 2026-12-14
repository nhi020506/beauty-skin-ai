# Beauty Skin AI

Website bán mỹ phẩm kết hợp AI phát hiện mụn từ ảnh khuôn mặt.

## Cấu trúc thư mục

Dự án chia **theo chức năng**: mỗi chức năng có một module ở backend (`backend/src/modules/`) và một feature **cùng tên** ở frontend (`frontend/src/features/`).

```
beauty-skin-ai/
├── docker-compose.yml           # chạy toàn bộ dự án bằng Docker
├── docs/                        # tài liệu thiết kế (ERD, API, đặc tả) - đang bổ sung
│
├── backend/                     # API (Node.js + Express + MySQL) - cổng 5050
│   ├── server.js                # điểm khởi động: đọc .env, chạy server
│   ├── Dockerfile  .env.example
│   ├── database/
│   │   ├── beauty_shop.sql      # file SQL tạo database (26 bảng)
│   │   ├── migrations/          # file SQL thay đổi database, chạy theo thứ tự 001, 002...
│   │   └── seeds/               # dữ liệu mẫu, tài khoản mẫu
│   ├── scripts/createAdmin.js   # tạo tài khoản Admin đầu tiên (chưa làm)
│   ├── uploads/  products/  skin/   # ảnh upload (không đưa lên git)
│   └── src/
│       ├── app.js               # tạo app Express, gắn các module vào /api
│       ├── config/              # db.js (kết nối MySQL), env.js (biến môi trường)
│       ├── middlewares/         # auth, permission, errorHandler, upload (đang là khung)
│       ├── utils/               # hàm tiện ích dùng chung
│       └── modules/             # mỗi chức năng 1 thư mục (xem modules/README.md)
│           ├── products/        # sản phẩm (đã có GET /api/products)
│           ├── categories/  auth/  account/  carts/  orders/  payments/
│           ├── reviews/  inventory/  consultations/  admin/  skin-analysis/
│
├── frontend/                    # Giao diện web (React + Vite) - cổng 5180
│   ├── Dockerfile  nginx.conf  .env.example
│   └── src/
│       ├── main.jsx, App.jsx
│       ├── router/AppRouter.jsx # khai báo tất cả đường dẫn
│       ├── layouts/             # ShopLayout (cửa hàng), AdminLayout (quản trị)
│       ├── components/          # thành phần dùng chung
│       ├── context/             # trạng thái đăng nhập
│       ├── services/api.js      # địa chỉ API (đọc từ VITE_API_URL)
│       ├── styles/global.css    # màu, font, style chung
│       ├── assets/              # ảnh, icon
│       └── features/            # mỗi chức năng 1 thư mục, cùng tên module backend (xem features/README.md)
│           ├── home/  products/  categories/  auth/  account/  carts/  orders/
│           ├── payments/  reviews/  inventory/  consultations/  admin/  skin-analysis/
│
└── ai-service/                  # Dịch vụ AI phát hiện mụn (Python + YOLO + FastAPI) - cổng 8000
    ├── app/main.py              # API: GET /health, POST /analyze (chưa làm)
    ├── dataset/  models/        # ảnh train và file model (không đưa lên git)
    ├── train/                   # notebook / cấu hình train trên Google Colab
    └── Dockerfile  requirements.txt
```

Chi tiết: [backend/src/modules/README.md](backend/src/modules/README.md), [frontend/src/features/README.md](frontend/src/features/README.md), [docs/README.md](docs/README.md).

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
| triển khai | Docker, Docker Compose, Nginx (phục vụ frontend) |

## Biến môi trường

| File | Biến |
|---|---|
| `backend/.env` (sao chép từ `backend/.env.example`) | `PORT`, `DB_*`, `JWT_SECRET`, `AI_SERVICE_URL`, `VNPAY_*` |
| `frontend/.env` (không bắt buộc, sao chép từ `frontend/.env.example`) | `VITE_API_URL` |

## Cách 1: chạy bằng Docker

```powershell
docker compose up --build
```

- Frontend: http://localhost:5180 – Backend: http://localhost:5050 – ai-service: http://localhost:8000
- Database chạy trong Docker ở cổng **3307** (để không trùng XAMPP), tự nạp `beauty_shop.sql` ở lần chạy đầu.

## Cách 2: chạy trên máy (XAMPP)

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
