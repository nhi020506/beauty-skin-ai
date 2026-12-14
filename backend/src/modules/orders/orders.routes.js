// khai bao duong dan cua module orders (don hang cua khach), gan vao /api/orders trong app.js
const express = require('express');
// const controller = require('./controllers/orders.controller'); // mo ra khi viet ham dau tien

const router = express.Router();

// TODO: cac duong dan se lam (giai doan 4) - bo dau // khi viet xong ham trong controller
// router.post('/', controller.create);              // POST /api/orders - dat hang tu gio hang
// router.get('/', controller.list);                 // GET /api/orders - danh sach don cua khach
// router.get('/:id', controller.getById);           // GET /api/orders/:id - chi tiet 1 don
// router.patch('/:id/cancel', controller.cancel);   // PATCH /api/orders/:id/cancel - huy don khi con cho xac nhan

module.exports = router;
