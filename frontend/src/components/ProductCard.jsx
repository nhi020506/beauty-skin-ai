// the hien thi 1 san pham trong danh sach

// TODO: hien anh, ten, thuong hieu, gia thap nhat, link toi /products/:id (giai doan 2)
export default function ProductCard({ product }) {
  return <article className="product-card">{product?.Name}</article>
}
