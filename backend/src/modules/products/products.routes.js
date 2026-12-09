// khai bao duong dan cua module san pham (gan vao /api/products)
const express = require('express');
const controller = require('./products.controller');

const router = express.Router();

router.get('/', controller.list); // GET /api/products

module.exports = router;
