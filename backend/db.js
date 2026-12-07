// ket noi toi MySQL (MariaDB cua XAMPP)
const mysql = require('mysql2/promise');

// tao "pool" = nhom ket noi dung chung, dung lai duoc nhieu lan
const pool = mysql.createPool({
  host: process.env.DB_HOST,
  port: process.env.DB_PORT,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_NAME,
  charset: 'utf8mb4', // de doc duoc tieng Viet co dau
});

module.exports = pool;