// cau SQL va xu ly du lieu san pham
const db = require('../../../config/db');

// luu y: API phia khach KHONG bao gio tra CostPrice (gia nhap)

// lay danh sach san pham (kem thuong hieu, danh muc, gia thap nhat, tong ton kho)
exports.getProducts = async () => {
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
  return rows;
};
