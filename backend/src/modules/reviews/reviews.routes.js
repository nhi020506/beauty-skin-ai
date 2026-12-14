// khai bao duong dan cua module reviews (danh gia san pham), gan vao /api/reviews trong app.js
const express = require('express');
// const controller = require('./controllers/reviews.controller'); // mo ra khi viet ham dau tien

const router = express.Router();

// TODO: cac duong dan se lam (giai doan 4) - bo dau // khi viet xong ham trong controller
// router.get('/product/:productId', controller.listByProduct); // GET /api/reviews/product/:productId - danh gia cua 1 san pham
// router.post('/', controller.create);              // POST /api/reviews - khach danh gia san pham da mua

module.exports = router;
