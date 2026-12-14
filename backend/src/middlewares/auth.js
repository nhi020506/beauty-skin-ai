// middleware xac thuc dang nhap (JWT)
// KHUNG: hien chi cho qua (next), chua kiem tra gi

// TODO: doc header "Authorization: Bearer <token>", kiem tra JWT bang JWT_SECRET,
//       tu choi neu tai khoan IsActive = 0, gan thong tin vao req.user (giai doan 3)
function verifyToken(req, res, next) {
  next();
}

// TODO: chi cho qua neu req.user.type === 'customer' (giai doan 3)
function requireCustomer(req, res, next) {
  next();
}

// TODO: chi cho qua neu req.user.type === 'staff' (giai doan 3)
function requireStaff(req, res, next) {
  next();
}

module.exports = { verifyToken, requireCustomer, requireStaff };
