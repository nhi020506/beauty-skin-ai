// doc cau hinh tu file .env
require('dotenv').config();

const express = require('express');
const cors = require('cors');
const db = require('./db');

const app = express();

// cho phep frontend (cong 5180) goi API
app.use(cors({ origin: 'http://localhost:5180' }));
// cho phep doc du lieu JSON gui len
app.use(express.json());

// API kiem tra server va ket noi database
app.get('/api/health', async (req, res) => {
  try {
    await db.query('SELECT 1');
    res.json({ status: 'ok', database: 'connected' });
  } catch (err) {
    res.status(500).json({ status: 'error', database: err.message });
  }
});

// API lay danh sach san pham (kem thuong hieu, danh muc, gia thap nhat, tong ton kho)
app.get('/api/products', async (req, res) => {
  try {
    const [rows] = await db.query(`
      SELECT p.Id, p.Name, p.Thumbnail,
             b.Name AS BrandName,
             c.Name AS CategoryName,
             MIN(v.SellingPrice) AS MinPrice,
             SUM(v.StockQuantity) AS TotalStock
      FROM products p
      LEFT JOIN brands b ON p.BrandId = b.Id
      LEFT JOIN categories c ON p.CategoryId = c.Id
      LEFT JOIN productvariants v ON v.ProductId = p.Id AND v.IsActive = 1
      WHERE p.IsActive = 1
      GROUP BY p.Id, p.Name, p.Thumbnail, b.Name, c.Name
      ORDER BY p.Id
    `);
    res.json(rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Loi khi lay danh sach san pham' });
  }
});

// chay server
const PORT = process.env.PORT || 5050;
app.listen(PORT, () => {
  console.log(`Server dang chay tai http://localhost:${PORT}`);
});