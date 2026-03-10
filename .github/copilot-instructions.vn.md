# Hướng dẫn GitHub Copilot — Vue AI Boilerplate

File này định nghĩa các quy tắc cố định cho GitHub Copilot khi làm việc trong project Vue 3 này.

---

## Tech Stack

- **Vue 3.5** với `<script setup>` (CHỈ Composition API — Options API bị cấm)
- **Pinia ^3** cho quản lý state (composition store API)
- **Vue Router ^5** với lazy-loaded route
- **Vite** với alias `@/` trỏ đến `src/`
- **JavaScript ES Modules** (KHÔNG phải TypeScript)
- **Vitest** cho unit test, **Cypress** cho E2E
- **Oxlint + ESLint + Prettier**: không dấu chấm phẩy, single quote, chiều rộng 100 ký tự

---

## Quy tắc Bắt buộc (Luôn Áp dụng)

### Code Style
- Không dấu chấm phẩy cuối câu
- Single quote cho string (`'example'`, không phải `"example"`)
- 2 dấu cách thụt đầu dòng
- Template literal cho nối string: `` `Xin chào ${name}` ``

### Đặt tên
- Biến và hàm: `camelCase`
- Component: `PascalCase`
- Composable: `use` + `PascalCase` (vd: `useUserProfile`)
- Hằng số: `SCREAMING_SNAKE_CASE`
- Biến boolean: tiền tố `is`/`has`/`can` (vd: `isLoading`, `hasError`)
- Tên event: `kebab-case` (vd: `confirm-delete`)

### Hàm
- Mỗi hàm chỉ làm MỘT việc (Chịu trách nhiệm đơn — quy tắc quan trọng nhất)
- Tối đa 2 tham số. Dùng object destructuring nếu cần nhiều hơn
- Tên hàm phải là động từ mô tả hành động
- Không có side effect ngoài mục đích đã khai báo của hàm

### Vue Components
- Luôn dùng `<script setup>` — không bao giờ dùng Options API hoặc class component
- Thứ tự file component: `<script setup>` → `<template>` → `<style scoped>`
- `v-for` phải luôn có `:key` với định danh duy nhất, ổn định
- Không đặt `v-if` và `v-for` trên cùng phần tử (dùng wrapper `<template>`)
- Không có inline style — dùng scoped CSS class

### Biến Môi trường
- Dùng `import.meta.env.VITE_*` (KHÔNG phải `process.env`)
- Không bao giờ đặt secret hoặc API key trong frontend code — chúng hiển thị trên browser

### Quản lý State (Pinia)
- Dùng `defineStore` với pattern composition API
- `ref()` = state, `computed()` = getter, `function` = action
- State có thể thay đổi nằm trong store, không phải biến toàn cục

---

## Anti-Pattern Cần Tránh

```js
// ✗ Options API
export default { data() { ... } }

// ✗ Khai báo var
var count = 0

// ✗ So sánh lỏng lẻo
if (value == null)

// ✗ process.env trong Vite
const url = process.env.API_URL

// ✗ Magic number
if (items.length > 25)

// ✗ Tên mơ hồ
const data = fetchUser()
const temp = computeTotal()
```

---

## Tiêu chuẩn Testing

- File test: `src/__tests__/ComponentName.spec.js`
- Theo pattern AAA: Arrange → Act → Assert
- Dùng thuộc tính `data-testid` cho selector (không dùng CSS class hoặc kiểu phần tử)
- Test hành vi, không test implementation detail
- Mock phụ thuộc bên ngoài (`vi.fn()`, `vi.mock()`)

---

## Chỉ mục Instructions

Hướng dẫn bổ sung theo ngữ cảnh:
- `.github/instructions/coding-standards.instructions.md` — chi tiết quy ước standards đầy đủ
- `.github/instructions/vue-components.instructions.md` — pattern component Vue
- `.github/instructions/vue-testing.instructions.md` — pattern testing
- `.github/instructions/project-context.instructions.md` — quy tắc dành riêng cho project (cần cấu hình)
