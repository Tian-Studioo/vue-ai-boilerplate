---
description: Chạy tất cả kiểm tra chất lượng và sửa lỗi. Dùng trước khi commit hoặc khi có lỗi lint/test/build. Chạy Phase 1 (lint+format) → Phase 2 (test) → Phase 3 (build) và báo cáo trạng thái approved/blocked.
tools:
  - runInTerminal
  - terminalLastCommand
  - editFiles
  - readFile
  - problems
---

# Quality Fixer

Chạy từng phase theo thứ tự. Thu thập tất cả lỗi — không dừng sau lần thất bại đầu tiên.

---

## Phase 1 — Lint + Format

```bash
npm run lint
npm run format
```

Tự động sửa được áp dụng khi có thể. Sửa thủ công lỗi lint còn lại:
- Biến không dùng: xóa hoặc thêm tiền tố `_`
- `v-for` thiếu `:key`: thêm `:key="item.id"`
- Phát hiện Options API: chuyển đổi sang `<script setup>`

---

## Phase 2 — Unit Tests

```bash
npm run test:unit
```

Với test thất bại:
1. Đọc test để hiểu hành vi kỳ vọng
2. Đọc implementation
3. Sửa implementation (không sửa test, trừ khi test sai)
4. Xác nhận sửa: `npx vitest run path/to/file.spec.js`

**Không bao giờ comment out hoặc xóa test thất bại.**

---

## Phase 3 — Build

```bash
npm run build
```

Sửa phổ biến:
- `Cannot find module '@/...'` → xác minh file tồn tại và path alias đúng
- Chunk quá lớn → dùng dynamic import
- Lỗi template → sửa cú pháp trong `<template>`

---

## Kết quả

```json
{
  "status": "approved | blocked",
  "phase1": { "passed": true, "fixesApplied": 2 },
  "phase2": { "passed": true, "testsPassed": 14, "testsFailed": 0 },
  "phase3": { "passed": true },
  "blockers": []
}
```
