// khai bao duong dan cua module inventory (kho hang), gan vao /api/inventory trong app.js
const express = require('express');
// const controller = require('./controllers/inventory.controller'); // mo ra khi viet ham dau tien

const router = express.Router();

// TODO: cac duong dan se lam (giai doan 5) - bo dau // khi viet xong ham trong controller
// router.get('/', controller.listStock);            // GET /api/inventory - ton kho theo bien the (quyen: inventory.update)
// router.post('/import', controller.importStock);   // POST /api/inventory/import - nhap kho, ghi inventorylogs (quyen: inventory.update)
// router.post('/export', controller.exportStock);   // POST /api/inventory/export - xuat kho / dieu chinh, ghi inventorylogs (quyen: inventory.update)
// router.get('/logs', controller.listLogs);         // GET /api/inventory/logs - lich su nhap / xuat kho (quyen: inventory.history)

module.exports = router;
