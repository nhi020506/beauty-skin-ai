// goi API cua module products o backend
import { API_URL } from '../../services/api.js'

// lay danh sach san pham: GET /api/products
export async function getProducts() {
  const res = await fetch(`${API_URL}/products`)
  if (!res.ok) throw new Error('Khong lay duoc danh sach san pham')
  return res.json()
}

// TODO: getProductById(id), getCategories(), getBrands() (giai doan 2)
