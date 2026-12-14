// khai bao duong dan cua module auth (dang ky / dang nhap), gan vao /api/auth trong app.js
const express = require('express');
// const controller = require('./controllers/auth.controller'); // mo ra khi viet ham dau tien

const router = express.Router();

// TODO: cac duong dan se lam (giai doan 3) - bo dau // khi viet xong ham trong controller
// router.post('/register', controller.register);    // POST /api/auth/register - khach dang ky (FullName, PhoneNumber, Email, Password)
// router.post('/login', controller.login);          // POST /api/auth/login - khach dang nhap bang email hoac SDT + mat khau
// router.post('/staff/login', controller.staffLogin); // POST /api/auth/staff/login - nhan vien dang nhap bang Username + mat khau
// router.get('/me', controller.me);                 // GET /api/auth/me - thong tin nguoi dang dang nhap (staff kem vai tro + quyen)

module.exports = router;
