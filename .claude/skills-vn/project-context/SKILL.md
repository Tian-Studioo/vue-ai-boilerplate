---
name: project-context
description: Thông tin dành riêng cho project — tên, mục đích, các domain chính, endpoint API và quy ước đặc thù. Tải skill này để nhận hướng dẫn phù hợp với project thay vì hướng dẫn chung. TODO [PROJECT]: Cập nhật file này khi bắt đầu project thật bằng lệnh /project-inject.
---

# Ngữ cảnh Project

> **TODO [PROJECT]**: File này là PLACEHOLDER. Khi bắt đầu project thật từ template này,
> chạy lệnh `/project-inject` (Claude Code) để điền thông tin thực tế, hoặc thay thủ công tất cả
> token `YOUR_*` phía dưới.
>
> Sau khi hoàn tất, xóa phần hướng dẫn này.

---

## Tổng quan Project

- **Tên**: `YOUR_PROJECT_NAME`
- **Mô tả**: `YOUR_PROJECT_DESCRIPTION`
- **Đối tượng chính**: `YOUR_PRIMARY_AUDIENCE` (vd: end-user/admin/internal team)
- **Trạng thái**: `YOUR_PROJECT_STATUS` (vd: MVP / Production / Prototype)

---

## Quy tắc Domain

```
# TODO [PROJECT]: Liệt kê các domain/tính năng chính
# Ví dụ:
# - Xác thực: Đăng nhập/Đăng ký/Quản lý session
# - Quản lý sản phẩm: CRUD, quản lý danh mục
# - Checkout: Giỏ hàng, thanh toán, đơn hàng
```

Các domain chính:
1. `YOUR_DOMAIN_1`
2. `YOUR_DOMAIN_2`
3. `YOUR_DOMAIN_3`

---

## API Backend

- **URL Base**: `YOUR_API_BASE_URL` (vd: `https://api.yourapp.com/v1`)
- **Xác thực**: `YOUR_AUTH_METHOD` (vd: Bearer token / Cookie / API key)
- **Cơ sở dữ liệu**: `YOUR_DATABASE` (vd: PostgreSQL / MongoDB / Supabase)

### Endpoint chính

```
# TODO [PROJECT]: Liệt kê endpoint API chính
# Ví dụ:
# GET  /auth/me             — Lấy thông tin user đang đăng nhập
# POST /auth/login          — Đăng nhập
# GET  /products            — Danh sách sản phẩm
# POST /products            — Tạo sản phẩm
# GET  /products/:id        — Chi tiết sản phẩm
```

---

## Kiến trúc State

```
# TODO [PROJECT]: Mô tả Pinia store nào sẽ được tạo
# Ví dụ:
# - useAuthStore: user session, quyền, trạng thái đăng nhập
# - useProductStore: danh mục sản phẩm, cache, filter
# - useCartStore: giỏ hàng items, tính toán tổng
```

Store chính:
- `YOUR_STORE_1`
- `YOUR_STORE_2`

---

## Quy ước đặc thù Project

```
# TODO [PROJECT]: Điền quy tắc cụ thể, KHÔNG phải quy tắc Vue tổng quát
# Ví dụ:
# - Tất cả gọi API phải đi qua src/services/api/ (không fetch trực tiếp trong component)
# - Error message phải dùng i18n key (không dùng string tiếng Anh thuần)
# - Dữ liệu form phải validate bằng yup trước khi submit
```

1. `YOUR_CONVENTION_1`
2. `YOUR_CONVENTION_2`

---

## Cấu hình Môi trường

```env
# TODO [PROJECT]: Sao chép từ .env.example và điền
VITE_API_URL=YOUR_API_URL
VITE_APP_NAME=YOUR_PROJECT_NAME
```

---

## Tài nguyên bên ngoài

```
# TODO [PROJECT]: Link đến các tài liệu quan trọng
# Ví dụ:
# - Figma: https://figma.com/...
# - API docs: https://...
# - Jira board: https://...
```

- Thiết kế (Figma): `YOUR_FIGMA_URL`
- Tài liệu API: `YOUR_API_DOCS_URL`
- Issue tracker: `YOUR_ISSUE_TRACKER_URL`
