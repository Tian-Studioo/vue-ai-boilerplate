---
name: task
description: Thực thi một task đơn, được xác định chính xác với độ chính xác skill đầy đủ. Dùng khi có một task rõ ràng, có giới hạn (một component, một composable, một fix) không cần quy trình implement đầy đủ. Tải tất cả skill, áp dụng TDD, chạy quality gate.
---

# /task — Thực thi Task Đơn

## Cách dùng

```
/task [mô tả task đơn]
```

Ví dụ:
- `/task Tạo component UserAvatar.vue hiển thị ảnh user với fallback initials`
- `/task Thêm state isLoading vào useAuthStore và expose qua computed`
- `/task Fix: ProductCard.vue hiển thị giá cũ sau khi store cập nhật`

---

## Quy trình

### 1. Tải Skills
- `.claude/skills/coding-standards/SKILL.md`
- `.claude/skills/vue-rules/SKILL.md`
- `.claude/skills/vue-testing/SKILL.md`
- `.claude/skills/project-context/SKILL.md`

### 2. Đọc File Mục tiêu
Đọc bất kỳ file nào sẽ được tạo hoặc chỉnh sửa. Hiểu pattern hiện tại.

### 3. Kiểm tra Code Tương tự
```bash
grep -r "[pattern liên quan]" src/ --include="*.vue" --include="*.js" -l
```
Nếu tìm thấy 3+ implementation tương tự → tạo abstraction dùng chung (Rule of Three).

### 4. Chu kỳ TDD

**Red**: Viết test thất bại trước
```js
// src/__tests__/ComponentName.spec.js
describe('ComponentName', () => {
  it('làm điều kỳ vọng', () => {
    // code test — sẽ thất bại cho đến khi implementation tồn tại
  })
})
```

**Green**: Implement code tối thiểu để test pass

**Refactor**: Loại bỏ trùng lặp, cải thiện rõ ràng

### 5. Quality Gate
```bash
npm run lint && npm run test:unit && npm run build
```

---

## Quy tắc Dừng Tự động

| Điều kiện | Hành động |
|-----------|-----------|
| Hơn 3 file cần thay đổi | Dừng — đề xuất dùng `/implement` thay thế |
| Cùng lỗi xảy ra 2 lần | Dừng — báo cáo phân tích nguyên nhân gốc cho user |
| Task không rõ ràng từ đầu | Dừng — yêu cầu làm rõ |

---

## Output

```
Task: [mô tả]
Trạng thái: completed ✓

Files:
  MỚI  src/components/UserAvatar.vue
  MỚI  src/__tests__/UserAvatar.spec.js

Tests: 5 thêm mới, tất cả passing
Lint: passed
Build: passed
```
