// ket noi toi MySQL (MariaDB cua XAMPP)
const mysql = require('mysql2/promise');

// tao "pool" = nhom ket noi dung chung, dung lai duoc nhieu lan
// neu .env thieu bien nao thi dung gia tri mac dinh cua XAMPP
const pool = mysql.createPool({
  host: process.env.DB_HOST || 'localhost',
  port: Number(process.env.DB_PORT) || 3306,
  user: process.env.DB_USER || 'root',
  password: process.env.DB_PASSWORD || '',
  database: process.env.DB_NAME || 'beauty_shop',
  charset: 'utf8mb4', // de doc duoc tieng Viet co dau
});

module.exports = pool;