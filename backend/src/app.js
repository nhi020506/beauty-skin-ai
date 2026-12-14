// tao express app: cau hinh chung, /api/health va gan cac module vao /api
const express = require('express');
const cors = require('cors');
const db = require('./config/db');

const app = express();

// cho phep frontend (cong 5180) goi API
app.use(cors({ origin: 'http://localhost:5180' }));
// cho phep doc du lieu JSON gui len
app.use(express.json());

// kiem tra server va ket noi database
app.get('/api/health', async (req, res) => {
  try {
    await db.query('SELECT 1');
    res.json({ status: 'ok', database: 'connected' });
  } catch (err) {
    res.status(500).json({ status: 'error', database: err.message });
  }
});

// ---- cac module: moi chuc nang 1 duong dan goc ----
// (module nao chua viet route thi chua co API, goi vao se tra 404)
app.use('/api/products', require('./modules/products/products.routes'));                // san pham (da chay GET /api/products)
app.use('/api/categories', require('./modules/categories/categories.routes'));          // danh muc, thuong hieu - giai doan 2
app.use('/api/auth', require('./modules/auth/auth.routes'));                             // dang ky, dang nhap - giai doan 3
app.use('/api/account', require('./modules/account/account.routes'));                    // ho so khach hang - giai doan 3
app.use('/api/carts', require('./modules/carts/carts.routes'));                          // gio hang - giai doan 4
app.use('/api/orders', require('./modules/orders/orders.routes'));                       // don hang - giai doan 4
app.use('/api/payments', require('./modules/payments/payments.routes'));                 // thanh toan online - giai doan 4
app.use('/api/reviews', require('./modules/reviews/reviews.routes'));                    // danh gia - giai doan 4
app.use('/api/inventory', require('./modules/inventory/inventory.routes'));              // kho hang - giai doan 5
app.use('/api/consultations', require('./modules/consultations/consultations.routes')); // tu van - giai doan 5
app.use('/api/admin', require('./modules/admin/admin.routes'));                          // khu quan tri - giai doan 5
app.use('/api/skin-analysis', require('./modules/skin-analysis/skin-analysis.routes')); // phan tich da bang AI - giai doan 6

// TODO: gan middleware bat loi chung o cuoi cung: app.use(require('./middlewares/errorHandler')) (giai doan 3)

module.exports = app;
