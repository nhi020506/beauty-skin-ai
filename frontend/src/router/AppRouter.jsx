// khai bao tat ca duong dan cua website
import { BrowserRouter, Routes, Route } from 'react-router-dom'

import ShopLayout from '../layouts/ShopLayout.jsx'
import AdminLayout from '../layouts/AdminLayout.jsx'
import ProtectedRoute from '../components/ProtectedRoute.jsx'
import AdminRoute from '../components/AdminRoute.jsx'
import NotFoundPage from '../components/NotFoundPage.jsx'

// trang phia khach
import HomePage from '../features/home/HomePage.jsx'
import ProductListPage from '../features/products/ProductListPage.jsx'
import ProductDetailPage from '../features/products/ProductDetailPage.jsx'
import LoginPage from '../features/auth/LoginPage.jsx'
import CartPage from '../features/cart/CartPage.jsx'
import CheckoutPage from '../features/cart/CheckoutPage.jsx'
import AccountPage from '../features/account/AccountPage.jsx'
import OrdersPage from '../features/orders/OrdersPage.jsx'

// trang quan tri
import AdminLoginPage from '../features/auth/AdminLoginPage.jsx'
import DashboardPage from '../features/admin/DashboardPage.jsx'
import ProductsPage from '../features/admin/ProductsPage.jsx'
import ProductFormPage from '../features/admin/ProductFormPage.jsx'
import InventoryPage from '../features/admin/InventoryPage.jsx'
import AdminOrdersPage from '../features/admin/AdminOrdersPage.jsx'
import CustomersPage from '../features/admin/CustomersPage.jsx'
import ReviewsPage from '../features/admin/ReviewsPage.jsx'
import StaffPage from '../features/admin/StaffPage.jsx'
import RolesPage from '../features/admin/RolesPage.jsx'

export default function AppRouter() {
  return (
    <BrowserRouter>
      <Routes>
        {/* phia khach: co header + footer */}
        <Route element={<ShopLayout />}>
          <Route path="/" element={<HomePage />} />
          <Route path="/products" element={<ProductListPage />} />
          <Route path="/products/:id" element={<ProductDetailPage />} />
          <Route path="/login" element={<LoginPage />} />
          <Route path="/cart" element={<ProtectedRoute><CartPage /></ProtectedRoute>} />
          <Route path="/checkout" element={<ProtectedRoute><CheckoutPage /></ProtectedRoute>} />
          <Route path="/account" element={<ProtectedRoute><AccountPage /></ProtectedRoute>} />
          <Route path="/orders" element={<ProtectedRoute><OrdersPage /></ProtectedRoute>} />
          <Route path="*" element={<NotFoundPage />} />
        </Route>

        {/* dang nhap quan tri: khong dung layout */}
        <Route path="/admin/login" element={<AdminLoginPage />} />

        {/* quan tri: menu doc trai + thanh tren */}
        {/* TODO: truyen permission cho tung trang, vd <AdminRoute permission="order.view"> (giai doan 3) */}
        <Route path="/admin" element={<AdminRoute><AdminLayout /></AdminRoute>}>
          <Route index element={<DashboardPage />} />
          <Route path="products" element={<ProductsPage />} />
          <Route path="products/:id" element={<ProductFormPage />} />
          <Route path="inventory" element={<InventoryPage />} />
          <Route path="orders" element={<AdminOrdersPage />} />
          <Route path="customers" element={<CustomersPage />} />
          <Route path="reviews" element={<ReviewsPage />} />
          <Route path="staff" element={<StaffPage />} />
          <Route path="roles" element={<RolesPage />} />
        </Route>
      </Routes>
    </BrowserRouter>
  )
}
