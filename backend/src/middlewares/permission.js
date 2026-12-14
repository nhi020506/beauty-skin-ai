// middleware kiem tra quyen cua nhan vien
// cach dung: router.patch('/:id/ship', requirePermission('order.ship'), controller.ship)
// KHUNG: hien chi cho qua (next), chua kiem tra gi

// TODO: doc quyen cua vai tro tu bang rolepermissions + permissions,
//       Admin luon qua, thieu quyen thi tra 403 (giai doan 3)
// eslint-disable-next-line no-unused-vars
function requirePermission(code) {
  return (req, res, next) => {
    next();
  };
}

module.exports = { requirePermission };
