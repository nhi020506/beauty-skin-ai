// diem khoi dong backend: doc .env, lay app va chay server
require('dotenv').config(); // phai goi dau tien de db.js doc duoc bien moi truong

const app = require('./src/app');

const PORT = process.env.PORT || 5050;
app.listen(PORT, () => {
  console.log(`Server dang chay tai http://localhost:${PORT}`);
});
