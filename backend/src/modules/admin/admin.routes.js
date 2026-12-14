// khai bao duong dan cua module admin (khu quan tri), gan vao /api/admin trong app.js
const express = require('express');
// const controller = require('./controllers/admin.controller'); // mo ra khi viet ham dau tien

const router = express.Router();

// TODO: cac duong dan se lam (giai doan 5) - bo dau // khi viet xong ham trong controller
// router.get('/dashboard', controller.getDashboard); // GET /api/admin/dashboard - so lieu tong quan (quyen: dashboard.view)
// router.get('/products', controller.listProducts); // GET /api/admin/products - danh sach san pham (quyen: product.view)
// router.post('/products', controller.createProduct); // POST /api/admin/products - them san pham (quyen: product.create)
// router.put('/products/:id', controller.updateProduct); // PUT /api/admin/products/:id - sua san pham (quyen: product.update)
// (nhap / xuat kho: da chuyen sang module inventory - /api/inventory)
// (danh muc, thuong hieu: module categories - /api/categories; tu van: module consultations)
// router.get('/orders', controller.listOrders);     // GET /api/admin/orders - danh sach don (quyen: order.view)
// router.patch('/orders/:id/ship', controller.shipOrder); // PATCH /api/admin/orders/:id/ship - giao van chuyen (quyen: order.ship)
// router.get('/customers', controller.listCustomers); // GET /api/admin/customers - danh sach khach (quyen: customer.view)
// router.get('/reviews', controller.listReviews);   // GET /api/admin/reviews - danh sach danh gia (quyen: review.view)
// router.get('/staff', controller.listStaff);       // GET /api/admin/staff - danh sach nhan vien (quyen: staff.manage)
// router.get('/roles', controller.listRoles);       // GET /api/admin/roles - vai tro va quyen (quyen: role.manage)

module.exports = router;
