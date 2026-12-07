// doc cau hinh tu file .env
require('dotenv').config();

const express = require('express');
const cors = require('cors');

const app = express();

// cho phep frontend (cong 5180) goi API
app.use(cors({ origin: 'http://localhost:5180' }));
// cho phep doc du lieu JSON gui len
app.use(express.json());

// API kiem tra server co dang chay khong
app.get('/api/health', (req, res) => {
  res.json({ status: 'ok', message: 'Backend Beauty Skin AI dang chay' });
});

// du lieu mau tam thoi (sau nay se lay tu MySQL)
const products = [
  { id: 1, name: 'Sua rua mat Salicylic Acid', price: 250000 },
  { id: 2, name: 'Serum Niacinamide 10%', price: 320000 },
  { id: 3, name: 'Kem duong am cho da mun', price: 280000 },
];

// API lay danh sach san pham
app.get('/api/products', (req, res) => {
  res.json(products);
});

// chay server
const PORT = process.env.PORT || 5050;
app.listen(PORT, () => {
  console.log(`Server dang chay tai http://localhost:${PORT}`);
});