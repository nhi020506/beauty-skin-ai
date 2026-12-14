// khung trang quan tri: menu doc trai + thanh tren + noi dung
import { NavLink, Outlet } from 'react-router-dom'

// TODO: chi hien muc menu ma nguoi dung co quyen (giai doan 3)
const menu = [
  { to: '/admin', label: 'Tổng quan' },
  { to: '/admin/orders', label: 'Đơn hàng' },
  { to: '/admin/products', label: 'Sản phẩm' },
  { to: '/admin/products/new', label: 'Thêm sản phẩm' },
  { to: '/admin/categories', label: 'Danh mục & Thương hiệu' },
  { to: '/admin/inventory', label: 'Tồn kho' },
  { to: '/admin/inventory/history', label: 'Lịch sử kho' },
  { to: '/admin/customers', label: 'Khách hàng' },
  { to: '/admin/reviews', label: 'Đánh giá' },
  { to: '/admin/promotions', label: 'Khuyến mãi' },
  { to: '/admin/consultations', label: 'Phiếu tư vấn' },
  { to: '/admin/staff', label: 'Nhân viên' },
  { to: '/admin/roles', label: 'Phân quyền' },
]

export default function AdminLayout() {
  return (
    <div className="admin-layout">
      <aside className="admin-sidebar">
        {menu.map((item) => (
          <NavLink key={item.to} to={item.to} end>
            {item.label}
          </NavLink>
        ))}
      </aside>

      <div>
        {/* TODO: ten nhan vien, nhan vai tro, nut Dang xuat (giai doan 3) */}
        <header className="admin-header"></header>

        <main>
          <Outlet />
        </main>
      </div>
    </div>
  )
}
