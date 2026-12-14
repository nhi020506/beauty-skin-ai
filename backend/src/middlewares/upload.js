// middleware upload anh (anh san pham, anh da mat)
// KHUNG: hien chi cho qua (next), chua luu file nao

// TODO: cai multer, chi nhan jpg / png / webp, toi da 5MB (giai doan 5)
//   - anh san pham luu vao uploads/products/
//   - anh da mat luu vao uploads/skin/
function uploadProductImage(req, res, next) {
  next();
}

function uploadSkinImage(req, res, next) {
  next();
}

module.exports = { uploadProductImage, uploadSkinImage };
