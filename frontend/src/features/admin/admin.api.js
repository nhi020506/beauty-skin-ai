// goi API cua module admin o backend
// eslint-disable-next-line no-unused-vars -- se dung khi viet cac ham ben duoi
import { API_URL } from '../../services/api.js'

// TODO: cac ham se viet (giai doan 5), moi ham can quyen tuong ung
//   getDashboard()                    GET   /api/admin/dashboard            dashboard.view
//   getAdminProducts(), saveProduct() GET/POST/PUT /api/admin/products    product.*
//   adjustInventory(data)             POST  /api/admin/inventory            inventory.update
//   getInventoryLogs()                GET   /api/admin/inventory/logs       inventory.history
//   getAdminOrders(), updateOrderStatus(id, action)  /api/admin/orders   order.*
//   getCustomers(), toggleLockCustomer(id)           /api/admin/customers customer.*
//   getReviews(), approveReview(id), replyReview(id) /api/admin/reviews   review.*
//   getStaff(), saveStaff(data)       /api/admin/staff                     staff.manage
//   getRoles(), updateRolePermissions(id, codes)     /api/admin/roles     role.manage
