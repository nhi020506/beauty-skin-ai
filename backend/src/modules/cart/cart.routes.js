// khai bao duong dan cua module cart (gio hang), gan vao /api/cart trong app.js
const express = require('express');
// const controller = require('./controllers/cart.controller'); // mo ra khi viet ham dau tien

const router = express.Router();

// TODO: cac duong dan se lam (giai doan 4) - bo dau // khi viet xong ham trong controller
// router.get('/', controller.getCart);              // GET /api/cart - lay gio hang cua khach
// router.post('/items', controller.addItem);        // POST /api/cart/items - them san pham vao gio
// router.patch('/items/:id', controller.updateItem); // PATCH /api/cart/items/:id - doi so luong
// router.delete('/items/:id', controller.removeItem); // DELETE /api/cart/items/:id - xoa khoi gio

module.exports = router;
