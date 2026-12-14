// khai bao duong dan cua module categories (danh muc, loai san pham, thuong hieu), gan vao /api/categories trong app.js
const express = require('express');
// const controller = require('./controllers/categories.controller'); // mo ra khi viet ham dau tien

const router = express.Router();

// TODO: cac duong dan se lam (giai doan 2) - bo dau // khi viet xong ham trong controller
// router.get('/', controller.listCategories);       // GET /api/categories - danh sach danh muc kem loai san pham (cong khai)
// router.get('/brands', controller.listBrands);     // GET /api/categories/brands - danh sach thuong hieu (cong khai)
// router.post('/', controller.createCategory);      // POST /api/categories - them danh muc (quyen: catalog.manage)
// router.put('/:id', controller.updateCategory);    // PUT /api/categories/:id - sua danh muc (quyen: catalog.manage)
// router.post('/brands', controller.createBrand);   // POST /api/categories/brands - them thuong hieu (quyen: catalog.manage)
// router.put('/brands/:id', controller.updateBrand); // PUT /api/categories/brands/:id - sua thuong hieu (quyen: catalog.manage)

module.exports = router;
