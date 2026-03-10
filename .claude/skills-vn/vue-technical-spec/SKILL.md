---
name: vue-technical-spec
description: Định nghĩa môi trường kỹ thuật Vue AI Boilerplate, cấu hình Vite, cấu trúc project, lệnh build và kiểm tra chất lượng, pattern Pinia store, và quy ước Vue Router. Dùng khi cấu hình môi trường project, thiết lập tính năng mới, hoặc xác định lệnh build/test.
---

# Thông số kỹ thuật — Vue AI Boilerplate

---

## Tech Stack

| Vai trò | Công nghệ | Phiên bản |
|---------|----------|----------|
| UI Framework | Vue 3 | ^3.5 |
| Quản lý state | Pinia | ^3.0 |
| Routing | Vue Router | ^5.0 |
| Build Tool | Vite | ^6.0 |
| Unit Testing | Vitest | latest |
| Component Testing | @vue/test-utils | ^2.4 |
| E2E Testing | Cypress | ^15 |
| Linting | Oxlint + ESLint | latest |
| Formatting | Prettier | latest |
| Ngôn ngữ | JavaScript (ES Modules) | — |

---

## Cấu trúc Project

```
src/
  App.vue               # Root component
  main.js               # Entry point: createApp + plugins
  router/
    index.js            # Cấu hình Vue Router
  stores/               # Pinia stores (use[Feature]Store.js)
  pages/                # Component cấp router ([Feature]Page.vue)
  components/
    common/             # Component UI dùng chung
    layout/             # Component layout (AppHeader, AppSidebar)
  composables/          # Hàm composable dùng chung (use[Feature].js)
  services/
    api/                # HTTP service modules
  assets/
    styles/             # CSS toàn cục
    fonts/
    icons/
    images/
  utils/                # Hàm tiện ích thuần
  directives/           # Custom Vue directive
  plugins/              # Định nghĩa Vue plugin
  middleware/           # Router middleware/guard
  config/               # Cấu hình cấp app
  modules/              # Feature module (nếu dùng module pattern)
```

---

## Biến môi trường

### Pattern: `import.meta.env` (quy ước Vite)

```js
// ✓ Đúng — biến môi trường Vite
const apiUrl = import.meta.env.VITE_API_URL || 'http://localhost:3000'
const appName = import.meta.env.VITE_APP_NAME || 'Vue App'

// ✗ Sai — process.env KHÔNG hoạt động trong Vite browser build
const apiUrl = process.env.API_URL
```

### Biến public (hiển thị cho browser) phải có tiền tố `VITE_`

```env
# .env.example
VITE_API_URL=https://api.yourapp.com
VITE_APP_NAME=YOUR_PROJECT_NAME

# TODO [PROJECT]: Tạo .env.local từ .env.example và điền giá trị thật
```

### Bảo mật: KHÔNG ĐẶT secret trong biến môi trường Vite

Toàn bộ frontend code công khai trong browser. API key, token và secret phải được xử lý phía server.

```js
// ✗ Nguy hiểm bảo mật — secret bị lộ trong bundle
const apiKey = import.meta.env.VITE_SECRET_KEY

// ✓ Đúng — backend proxy xử lý auth
const response = await fetch('/api/data') // Backend thêm auth header
```

---

## Pattern Entry Point

```js
// src/main.js
import { createApp } from 'vue'
import { createPinia } from 'pinia'
import App from './App.vue'
import router from './router'

const app = createApp(App)
app.use(createPinia())
app.use(router)
app.mount('#app')
```

---

## Lệnh Build

| Script | Lệnh | Mục đích |
|--------|------|---------|
| `npm run dev` | `vite` | Khởi động dev server |
| `npm run build` | `vite build` | Build production vào `dist/` |
| `npm run preview` | `vite preview` | Xem trước build production |
| `npm run test:unit` | `vitest` | Chạy unit test |
| `npm run test:e2e` | `cypress run` | Chạy E2E test |
| `npm run lint` | `run-s lint:*` | Oxlint + ESLint tự động sửa |
| `npm run format` | `prettier --write src/` | Format tất cả file src |
| `npm run lang:en` | `node scripts/switch-lang.js en` | Chuyển AI config sang Tiếng Anh |
| `npm run lang:vn` | `node scripts/switch-lang.js vn` | Chuyển AI config sang Tiếng Việt |

---

## Các giai đoạn kiểm tra chất lượng

Chạy các giai đoạn này theo thứ tự trước khi commit:

### Giai đoạn 1: Lint + Format
```bash
npm run lint      # oxlint + eslint tự động sửa
npm run format    # prettier
```

### Giai đoạn 2: Unit Tests
```bash
npm run test:unit
```

### Giai đoạn 3: Kiểm tra Build
```bash
npm run build
```

### Giai đoạn 4: E2E Tests (khi cần)
```bash
npm run preview &
npm run test:e2e
```

**Tất cả giai đoạn phải pass không có lỗi trước khi commit.**

---

## Code Style (từ .prettierrc.json + .oxlintrc.json)

- Không dấu chấm phẩy cuối câu
- Single quote cho string
- 100 ký tự chiều rộng dòng
- 2 dấu cách thụt đầu dòng
- LF line endings

---

## Cấu hình Vue Router

```js
// src/router/index.js
const routes = [
  // TODO [PROJECT]: Thêm routes tại đây
  // Pattern: { path: '/ten-route', name: 'tenRoute', component: () => import('@/pages/FeaturePage.vue') }
]
```

### Quy ước đặt tên Route
- **Path**: `/kebab-case/:tenThamSo`
- **Name**: `camelCase` (vd: `userProfile`, `orderHistory`)
- **Component**: Lazy-load với `() => import(...)` để code splitting

---

## Path Alias

| Alias | Trỏ đến | Ví dụ |
|-------|---------|-------|
| `@/` | `./src/` | `import { useUserStore } from '@/stores/userStore'` |

---

## Yêu cầu phi chức năng

- **Trình duyệt hỗ trợ**: Chrome/Firefox/Safari/Edge (2 major version mới nhất)
- **Hiệu suất**: Core Web Vitals compliant (LCP < 2.5s)
- **Bundle size**: Theo dõi với `npm run build`; chunk chính < 500KB
