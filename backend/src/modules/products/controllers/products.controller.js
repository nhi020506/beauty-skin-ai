// nhan yeu cau ve san pham, goi service, tra ket qua
const service = require('../services/products.service');

// GET /api/products
exports.list = async (req, res) => {
  try {
    const rows = await service.getProducts();
    res.json(rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Loi khi lay danh sach san pham' });
  }
};
