// khai bao duong dan cua module skin-analysis (phan tich da bang AI), gan vao /api/skin-analysis trong app.js
const express = require('express');
// const controller = require('./controllers/skin-analysis.controller'); // mo ra khi viet ham dau tien

const router = express.Router();

// TODO: cac duong dan se lam (giai doan 6) - bo dau // khi viet xong ham trong controller
// router.post('/analyze', controller.analyze);      // POST /api/skin-analysis/analyze - gui anh khuon mat, goi ai-service, tra ket qua mun + goi y san pham
// router.get('/history', controller.history);       // GET /api/skin-analysis/history - lich su phan tich da cua khach

module.exports = router;
