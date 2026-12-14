// khai bao duong dan cua module account (ho so khach hang), gan vao /api/account trong app.js
const express = require('express');
// const controller = require('./controllers/account.controller'); // mo ra khi viet ham dau tien

const router = express.Router();

// TODO: cac duong dan se lam (giai doan 3) - bo dau // khi viet xong ham trong controller
// router.get('/', controller.getProfile);           // GET /api/account - xem thong tin ca nhan
// router.put('/', controller.updateProfile);        // PUT /api/account - sua ho ten, SDT, dia chi

module.exports = router;
