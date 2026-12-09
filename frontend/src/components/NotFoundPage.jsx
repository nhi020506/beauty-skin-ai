// trang hien khi duong dan khong ton tai
import { Link } from 'react-router-dom'

export default function NotFoundPage() {
  return (
    <section className="page">
      <h1>Không tìm thấy trang</h1>
      <p>Trang bạn tìm không tồn tại hoặc đã bị xóa.</p>
      <p>
        <Link to="/">← Về trang chủ</Link>
      </p>
    </section>
  )
}
