// tao express app: cau hinh chung, /api/health va gan cac module vao /api
const express = require('express');
const cors = require('cors');
const db = require('./config/db');

const productsRoutes = require('./modules/products/products.routes');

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

// ---- cac module ----
app.use('/api/products', productsRoutes);
// TODO: gan them auth, account, cart, orders, reviews, admin, ai khi lam (giai doan 2 tro di)

module.exports = app;
