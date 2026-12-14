// khai bao duong dan cua module san pham (gan vao /api/products)
const express = require('express');
const controller = require('./controllers/products.controller');

const router = express.Router();

router.get('/', controller.list); // GET /api/products - danh sach san pham (DA CHAY)

// TODO: cac duong dan se lam (giai doan 2) - bo dau // khi viet xong ham trong controller
// router.get('/:id', controller.getById);           // GET /api/products/:id - chi tiet san pham kem bien the
// GET /api/categories va GET /api/brands: se gan them trong app.js

module.exports = router;
