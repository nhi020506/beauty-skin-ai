// noi goi API dung chung cho ca website

// dia chi backend: doc tu bien VITE_API_URL trong file .env (xem .env.example),
// neu khong khai bao thi dung mac dinh localhost:5050
export const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:5050/api'

// TODO: viet ham goi API (get, post, put, patch, delete), tu gan token vao header
//       "Authorization: Bearer <token>", gap 401 thi dang xuat (giai doan 2, 3)
