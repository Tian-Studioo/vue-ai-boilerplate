---
applyTo: "**"
---

# Ngữ cảnh Project

> **TODO [PROJECT]**: File này là PLACEHOLDER. Khi bắt đầu project thật từ template này,
> chạy `/project-inject` (Claude Code) hoặc thay thủ công tất cả token `YOUR_*`.
> Xóa khối hướng dẫn này sau khi thiết lập xong.

---

## Tổng quan Project

- **Tên**: `YOUR_PROJECT_NAME`
- **Mô tả**: `YOUR_PROJECT_DESCRIPTION`
- **Đối tượng chính**: `YOUR_PRIMARY_AUDIENCE`
- **Trạng thái**: `YOUR_PROJECT_STATUS`

---

## Domain Chính

```
# TODO [PROJECT]: Liệt kê các lĩnh vực tính năng/domain chính
```

1. `YOUR_DOMAIN_1`
2. `YOUR_DOMAIN_2`
3. `YOUR_DOMAIN_3`

---

## Cấu hình API

- **URL Base**: `YOUR_API_BASE_URL`
- **Phương thức xác thực**: `YOUR_AUTH_METHOD`

Endpoint chính:
```
# TODO [PROJECT]: Liệt kê endpoint API chính
# GET  /auth/me
# POST /auth/login
# GET  /resource
```

---

## Pinia Stores

```
# TODO [PROJECT]: Liệt kê Pinia store cần tạo
# useAuthStore — user session, quyền
# useFeatureStore — dữ liệu tính năng
```

---

## Quy ước Đặc thù Project

```
# TODO [PROJECT]: Liệt kê quy tắc đặc thù của PROJECT NÀY (không phải quy tắc Vue chung)
# Ví dụ: Tất cả API call phải đi qua src/services/api/
```

1. `YOUR_CONVENTION_1`
2. `YOUR_CONVENTION_2`

---

## Biến Môi trường

```env
# TODO [PROJECT]: Sao chép từ .env.example và điền giá trị
VITE_API_URL=YOUR_API_URL
VITE_APP_NAME=YOUR_PROJECT_NAME
```

---

## Tài nguyên Bên ngoài

- Thiết kế (Figma): `YOUR_FIGMA_URL`
- Tài liệu API: `YOUR_API_DOCS_URL`
- Issue tracker: `YOUR_ISSUE_TRACKER_URL`
