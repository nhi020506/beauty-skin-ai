// khung trang phia khach: header + noi dung + footer
import { Link, Outlet } from 'react-router-dom'

// TODO: thanh thong bao den, logo "Beauty Skin AI", o tim kiem,
//       Tai khoan / Dang nhap, so luong gio hang, footer 4 cot (giai doan 2)
export default function ShopLayout() {
  return (
    <>
      <header className="shop-header">
        <Link to="/">Trang chủ</Link>
        <Link to="/products">Sản phẩm</Link>
        <Link to="/skin-analysis">Phân tích da</Link>
        <Link to="/consultation">Tư vấn</Link>
        <Link to="/cart">Giỏ hàng</Link>
        <Link to="/account">Tài khoản</Link>
      </header>

      <main>
        <Outlet />
      </main>

      <footer className="shop-footer">
        <p>© 2026 Beauty Skin AI</p>
      </footer>
    </>
  )
}
