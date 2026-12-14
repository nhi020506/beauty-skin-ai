// khai bao duong dan cua module carts (gio hang), gan vao /api/carts trong app.js
const express = require('express');
// const controller = require('./controllers/carts.controller'); // mo ra khi viet ham dau tien

const router = express.Router();

// TODO: cac duong dan se lam (giai doan 4) - bo dau // khi viet xong ham trong controller
// router.get('/', controller.getCart);              // GET /api/carts - lay gio hang cua khach
// router.post('/items', controller.addItem);        // POST /api/carts/items - them san pham vao gio
// router.patch('/items/:id', controller.updateItem); // PATCH /api/carts/items/:id - doi so luong
// router.delete('/items/:id', controller.removeItem); // DELETE /api/carts/items/:id - xoa khoi gio

module.exports = router;
