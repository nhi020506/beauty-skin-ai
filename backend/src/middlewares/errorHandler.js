// middleware bat loi chung cho toan bo API
// KHUNG: hien chuyen loi cho Express xu ly mac dinh, CHUA gan vao app.js

// TODO: log loi, tra JSON { message } voi ma loi phu hop (400 / 404 / 500),
//       khong lo chi tiet loi o moi truong production;
//       gan vao CUOI app.js: app.use(errorHandler) (giai doan 3)
function errorHandler(err, req, res, next) {
  next(err);
}

module.exports = errorHandler;
