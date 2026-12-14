// khai bao duong dan cua module ai (phan tich da bang AI), gan vao /api/ai trong app.js
const express = require('express');
// const controller = require('./controllers/ai.controller'); // mo ra khi viet ham dau tien

const router = express.Router();

// TODO: cac duong dan se lam (giai doan 6) - bo dau // khi viet xong ham trong controller
// router.post('/analyze', controller.analyze);      // POST /api/ai/analyze - gui anh khuon mat, goi ai-service, tra ket qua mun + goi y san pham
// router.get('/history', controller.history);       // GET /api/ai/history - lich su phan tich da cua khach

module.exports = router;
