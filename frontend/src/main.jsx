// diem khoi dong frontend: nap style chung va render App vao #root
import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import './styles/global.css'
import App from './App.jsx'

// TODO: boc them <AuthProvider> khi lam dang nhap (giai doan 3)
createRoot(document.getElementById('root')).render(
  <StrictMode>
    <App />
  </StrictMode>,
)
