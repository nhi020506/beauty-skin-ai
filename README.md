# Beauty Skin AI

Website bán mỹ phẩm kết hợp AI phát hiện mụn từ ảnh khuôn mặt.

## Cấu trúc thư mục

```
beauty-skin-ai/
├── frontend/     # Giao diện web (React + Vite) - cổng 5180
├── backend/      # API (Node.js + Express + MySQL) - cổng 5050
│   └── database/beauty_shop.sql   # file SQL tạo database (22 bảng)
└── ai-service/   # Dịch vụ AI phát hiện mụn (Python + YOLO + FastAPI)
```

## Công nghệ

| Phần | Công nghệ |
|---|---|
| frontend | React, Vite |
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
