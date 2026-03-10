---
description: Quy trình implement tính năng đầy đủ. Tải tất cả ngữ cảnh, tư vấn tiếp cận, lên kế hoạch task, implement với TDD và chạy quality gate.
agent: agent
---

Implement tính năng sau: ${input:feature_description}

## Các bước thực hiện

1. **Tải ngữ cảnh**: Đọc tất cả file instruction (coding-standards, vue-components, vue-testing, project-context).

2. **Đánh giá tình huống**: Kiểm tra pattern tương tự trong `src/`. Tìm file liên quan.

3. **Tư vấn tiếp cận**: Xác định pattern tốt nhất (component/composable/store/service). Liệt kê quy tắc quy ước áp dụng.

4. **Lên kế hoạch task**: Chia implementation thành task nhỏ, có thể test. Liệt kê file cần tạo/chỉnh sửa.

5. **Thực thi với TDD**:
   - Viết test thất bại trước
   - Implement code tối thiểu để pass
   - Refactor cho rõ ràng

6. **Quality gate**:
   ```bash
   npm run lint && npm run format && npm run test:unit && npm run build
   ```

7. **Báo cáo**: Liệt kê file đã thay đổi, test đã thêm, kết quả chất lượng.

## Dừng nếu
- 5+ file cần thay đổi (báo cáo và hỏi cách tiếp tục)
- Cùng lỗi 2 lần — phân tích nguyên nhân gốc trước
