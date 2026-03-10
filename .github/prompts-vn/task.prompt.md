---
description: Thực thi một task đơn, có giới hạn với tuân thủ quy ước đầy đủ và TDD.
agent: agent
---

Thực thi task này: ${input:task_description}

## Quy trình

1. Tải instruction coding-standards, vue-components và vue-testing.
2. Đọc (các) file mục tiêu để hiểu code hiện tại.
3. Kiểm tra pattern tương tự: `grep -r "[pattern]" src/ -l`
4. **Red**: Viết test thất bại xác định hành vi kỳ vọng.
5. **Green**: Implement code tối thiểu để test pass.
6. **Refactor**: Loại bỏ trùng lặp, cải thiện khả năng đọc.
7. Chạy: `npm run lint && npm run test:unit`

## Checklist quy ước
- [ ] camelCase biến, PascalCase component, use+PascalCase composable
- [ ] Hàm ≤2 tham số, chịu trách nhiệm đơn, tên động từ, không side effect
- [ ] Chỉ `<script setup>`, Composition API
- [ ] `v-for` có `:key`, không `v-if`+`v-for` trên cùng phần tử
- [ ] `data-testid` trên phần tử tương tác

## Dừng nếu 3+ file cần thay đổi → đề xuất dùng `/implement` thay thế
