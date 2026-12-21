# WCA 2026

- `warmup/` – trang warmup (HTML + SCSS + JS bundle bằng esbuild)
- `coming-soon/` – trang coming soon (file HTML độc lập)

## Chạy local

**Windows:** nhấp đúp `start.bat` (cần Node.js). Trình duyệt tự mở http://localhost:5500/warmup/home.html

**Mac/Linux:**
```bash
cd warmup && npm install
npm run watch-css          # tự build SCSS -> css/main.css
cd .. && npx http-server -p 5500 -c-1
```

Phải mở qua web server có liệt kê thư mục (http-server, Live Server…), không mở trực tiếp file vì `importHtml.js` dùng `fetch`.

## Build
- `npm run build-js` – bundle `js/init.js` → `js/init-dist.js` (trang đang dùng file này)
- `npm run dist` – build JS + CSS minify (`css/main-dist.css`)
