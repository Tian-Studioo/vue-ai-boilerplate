---
name: diagnose
description: Phân tích nguyên nhân gốc dùng phương pháp 5 Whys. Dùng khi đối mặt với bug tái diễn, hành vi không mong muốn, test thất bại không rõ lý do, hoặc khi cùng vấn đề cứ xảy ra lại. CHỈ PHÂN TÍCH — không thay đổi code.
---

# /diagnose — Phân tích Nguyên nhân Gốc

## Cách dùng

```
/diagnose [mô tả vấn đề]
```

Ví dụ:
- `/diagnose User store bị reset khi refresh trang`
- `/diagnose ProductList render trống lần đầu nhưng hoạt động sau khi reload`
- `/diagnose test: "should display username" chỉ thất bại trên CI`

---

## Quy trình

### 1. Thu thập Bằng chứng

Đọc các file liên quan:
- Component hoặc module nơi triệu chứng xuất hiện
- (Các) store liên quan
- (Các) composable liên quan
- File test (nếu test đang thất bại)
- router/index.js (nếu liên quan đến navigation)

Chạy chẩn đoán khi cần:
```bash
# Kiểm tra sự khác biệt môi trường
cat .env.local 2>/dev/null || echo "không có .env.local"

# Kiểm tra cấu hình test
cat vitest.config.js

# Kiểm tra import trùng lặp
grep -r "from 'vue'" src/ --include="*.js" --include="*.vue" | head -20
```

### 2. Áp dụng 5 Whys

Hỏi "Tại sao?" 5 lần một cách có hệ thống:

```
Vấn đề: [mô tả triệu chứng quan sát được]

Tại sao 1: Tại sao [triệu chứng] xảy ra?
  → [câu trả lời dựa trên bằng chứng code]

Tại sao 2: Tại sao [câu trả lời Tại sao 1]?
  → [câu trả lời]

Tại sao 3: Tại sao [câu trả lời Tại sao 2]?
  → [câu trả lời]

Tại sao 4: Tại sao [câu trả lời Tại sao 3]?
  → [câu trả lời]

Tại sao 5: Tại sao [câu trả lời Tại sao 4]?
  → NGUYÊN NHÂN GỐC: [vấn đề cơ bản]
```

### 3. Yếu tố Đóng góp

Liệt kê các yếu tố đóng góp (không phải nguyên nhân gốc, nhưng làm vấn đề tệ hơn):
- Sự khác biệt môi trường (dev vs CI)
- Race condition (timing async)
- Mutation state (Pinia store bị mutate bên ngoài action)
- Vấn đề lifecycle component (timing `onMounted`)

### 4. Lựa chọn Giải pháp

Đề xuất 2-3 lựa chọn giải pháp với đánh đổi:

```
Lựa chọn A: [tên]
  Tiếp cận: [mô tả]
  Ưu điểm: [lợi ích]
  Nhược điểm: [nhược điểm]
  Khuyến nghị: có/không

Lựa chọn B: [tên]
  ...
```

---

## Output

```
## Báo cáo Chẩn đoán: [vấn đề]

### Nguyên nhân Gốc
[tuyên bố rõ ràng về nguyên nhân gốc]

### Bằng chứng
- [file:dòng] — [nó cho thấy gì]

### Chuỗi 5 Whys
Tại sao 1 → Tại sao 2 → Tại sao 3 → Tại sao 4 → NGUYÊN NHÂN GỐC

### Fix Được Khuyến nghị
[Tên lựa chọn + mô tả một đoạn]

### Bước Tiếp theo
Dùng `/task Fix: [mô tả cụ thể]` để implement fix.
```
