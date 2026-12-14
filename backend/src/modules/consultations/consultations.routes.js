// khai bao duong dan cua module consultations (tu van khach hang), gan vao /api/consultations trong app.js
const express = require('express');
// const controller = require('./controllers/consultations.controller'); // mo ra khi viet ham dau tien

const router = express.Router();

// TODO: cac duong dan se lam (giai doan 5) - bo dau // khi viet xong ham trong controller
// router.post('/', controller.createRequest);       // POST /api/consultations - khach gui phieu yeu cau tu van
// router.get('/mine', controller.listMine);         // GET /api/consultations/mine - khach xem cac phieu tu van cua minh
// router.get('/', controller.listAll);              // GET /api/consultations - nhan vien tu van xem danh sach phieu (quyen: chua co trong DB)
// router.patch('/:id/reply', controller.reply);     // PATCH /api/consultations/:id/reply - nhan vien tu van tra loi phieu (quyen: chua co trong DB)

module.exports = router;
