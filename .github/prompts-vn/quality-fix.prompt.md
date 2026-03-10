---
description: Chạy tất cả kiểm tra chất lượng (lint, test, build) và sửa lỗi.
agent: agent
---

Chạy kiểm tra chất lượng và sửa tất cả lỗi.

## Phase 1 — Lint + Format
```bash
npm run lint
npm run format
```
Sửa lỗi lint còn lại không được tự động sửa:
- Biến không dùng → xóa hoặc thêm tiền tố `_`
- `v-for` thiếu `:key` → thêm `:key="item.id"`
- Options API → chuyển đổi sang `<script setup>`

## Phase 2 — Unit Tests
```bash
npm run test:unit
```
Với mỗi test thất bại:
- Đọc kỳ vọng test
- Sửa implementation (không sửa test)
- Chạy lại để xác nhận: `npx vitest run [file]`

**Không bao giờ xóa hoặc bỏ qua test thất bại.**

## Phase 3 — Build
```bash
npm run build
```
Sửa lỗi build (module không tìm thấy, kích thước chunk, cú pháp template).

## Output
Báo cáo:
- Phase 1: passed/blocked + sửa đã áp dụng
- Phase 2: X test passing, Y thất bại
- Phase 3: passed/blocked

**Trạng thái cuối: APPROVED (tất cả passed) | BLOCKED (còn thất bại)**
