import react from '@vitejs/plugin-react'
import { defineConfig } from 'vite'

// https://vite.dev/config/
export default defineConfig({
  plugins: [react()],
  // dat cong rieng cho du an Beauty Skin AI
  server: {
    port: 5180,
  },
})