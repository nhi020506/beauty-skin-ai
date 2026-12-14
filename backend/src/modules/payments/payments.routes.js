// khai bao duong dan cua module payments (thanh toan online (VNPay)), gan vao /api/payments trong app.js
const express = require('express');
// const controller = require('./controllers/payments.controller'); // mo ra khi viet ham dau tien

const router = express.Router();

// TODO: cac duong dan se lam (giai doan 4) - bo dau // khi viet xong ham trong controller
// router.post('/create', controller.createPayment); // POST /api/payments/create - tao link thanh toan cho don hang, tra URL sang cong thanh toan
// router.get('/return', controller.paymentReturn);  // GET /api/payments/return - cong thanh toan dua khach quay ve (chi de hien thi, KHONG xac nhan tien o day)
// router.get('/ipn', controller.paymentIpn);        // GET /api/payments/ipn - cong thanh toan bao ket qua cho server: kiem tra chu ky, so tien, cap nhat don
// router.get('/', controller.listPayments);         // GET /api/payments - danh sach giao dich de doi soat (quyen: payment.view - chua co trong DB)

module.exports = router;
