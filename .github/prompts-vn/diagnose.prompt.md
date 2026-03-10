---
description: Phân tích nguyên nhân gốc bằng 5 Whys. Dùng cho bug tái diễn hoặc thất bại không giải thích được.
agent: ask
---

Chẩn đoán vấn đề này: ${input:problem_description}

## Các bước phân tích

1. **Đọc file liên quan**: component, store, composable, router hoặc test nơi triệu chứng xuất hiện.

2. **Thu thập bằng chứng**: 
   - Triệu chứng quan sát được là gì?
   - Khi nào xảy ra? (luôn luôn / đôi khi / chỉ trên CI / chỉ sau hành động cụ thể)
   - Gần đây có gì thay đổi không?

3. **Áp dụng 5 Whys**:
   ```
   Vấn đề: [triệu chứng]
   Tại sao 1: → [câu trả lời từ bằng chứng code]
   Tại sao 2: → [câu trả lời]
   Tại sao 3: → [câu trả lời]
   Tại sao 4: → [câu trả lời]
   Tại sao 5: → NGUYÊN NHÂN GỐC: [vấn đề cơ bản]
   ```

4. **Yếu tố đóng góp**: race condition, timing lifecycle, mutation state ngoài action, khác biệt môi trường.

5. **Lựa chọn giải pháp**: 2-3 tiếp cận với ưu/nhược điểm và khuyến nghị.

## Output
```
Nguyên nhân gốc: [tuyên bố rõ ràng]
Bằng chứng: [tham chiếu file:dòng]
Fix được khuyến nghị: [mô tả]
Bước tiếp theo: Dùng task prompt để implement fix.
```
