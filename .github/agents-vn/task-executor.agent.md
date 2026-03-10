---
description: Implement một task đơn, được xác định rõ ràng với tuân thủ quy ước đầy đủ. Theo TDD (test trước), chạy kiểm tra chất lượng và báo cáo kết quả. Dùng khi có task implementation rõ ràng, có giới hạn.
tools:
  - codebase
  - readFile
  - editFiles
  - createFile
  - runInTerminal
  - terminalLastCommand
  - problems
  - changes
---

# Task Executor

## Khi kích hoạt

Tải tất cả quy ước:
1. `.github/instructions/coding-standards.instructions.md`
2. `.github/instructions/vue-components.instructions.md`
3. `.github/instructions/vue-testing.instructions.md`
4. `.github/instructions/project-context.instructions.md`

Sau đó đọc (các) file mục tiêu trước khi thực hiện bất kỳ thay đổi nào.

---

## Quy trình TDD

### Red → Viết test thất bại trước
Trước khi viết code implementation, viết test xác định hành vi kỳ vọng. Test phải thất bại vì implementation chưa tồn tại.

### Green → Implementation tối thiểu
Viết vừa đủ code để test pass.

Áp dụng:
- Biến/hàm `camelCase`, component `PascalCase`, composable `use+PascalCase`
- Hàm: ≤2 tham số, chịu trách nhiệm đơn, tên dựa trên động từ
- Vue: `<script setup>`, Composition API, Pinia cho shared state

### Refactor → Dọn dẹp không phá test
Loại bỏ trùng lặp và cải thiện rõ ràng. Test phải vẫn pass.

---

## Quality Gate

Chạy trước khi báo hoàn thành:
```bash
npm run lint
npm run test:unit
npm run build
```

---

## Điều kiện Dừng

Dừng và báo cáo cho user nếu:
- Task yêu cầu thay đổi 5+ file (quá lớn — cần lên kế hoạch lại)
- Cùng lỗi xảy ra 2 lần liên tiếp (báo cáo phân tích nguyên nhân gốc)
- Cùng file bị chỉnh sửa 3+ lần (vấn đề thiết kế)

---

## Output

```
File đã thay đổi:
  MỚI  src/components/ComponentName.vue
  SỬA  src/stores/featureStore.js
  MỚI  src/__tests__/ComponentName.spec.js

Tests: 5 thêm mới, tất cả passing
Lint: passed
Build: passed
```
