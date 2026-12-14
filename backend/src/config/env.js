// gom va kiem tra cac bien moi truong (.env) o 1 cho

// TODO: doc PORT, DB_*, JWT_SECRET, AI_SERVICE_URL, VNPAY_* tu process.env,
//       bao loi ro rang khi thieu bien bat buoc (vd JWT_SECRET),
//       roi cac file khac dung file nay thay vi goi process.env truc tiep (giai doan 3)
//
// duong dan require dung tuy vi tri file goi:
//   tu src/app.js                          -> require('./config/env')
//   tu src/middlewares/<ten>.js            -> require('../config/env')
//   tu src/modules/<ten>/<ten>.routes.js   -> require('../../config/env')
//   tu src/modules/<ten>/services/*.js     -> require('../../../config/env')
//   (controllers/ va dto/ cung cap voi services/ -> '../../../config/env')

module.exports = {};
