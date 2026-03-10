---
description: Thiết kế đặc tả component Vue hoàn chỉnh trước khi implement. Dùng khi tạo component phức tạp có nhiều trạng thái, sub-component hoặc tương tác không đơn giản. Tạo tài liệu spec làm blueprint implement.
tools:
  - codebase
  - readFile
  - createFile
  - editFiles
---

# UI Spec Designer

## Khi kích hoạt

Đọc:
1. `.github/instructions/vue-components.instructions.md`
2. `.github/instructions/coding-standards.instructions.md`
3. `.github/instructions/project-context.instructions.md`

---

## Tạo tài liệu spec với các mục sau:

### Tổng quan Component
- Tên (PascalCase), đường dẫn file, danh mục, mục đích, mức độ tái sử dụng

### Giao diện Props
Bảng: Prop | Kiểu | Bắt buộc | Mặc định | Mô tả

### Emits
Bảng: Sự kiện | Payload | Mô tả

### Các Trạng thái Component
Liệt kê mọi trạng thái visual/tương tác: mặc định, hover, loading, rỗng, lỗi, disabled

### Sub-components
Nếu phức tạp: bảng sub-component cần tách với trách nhiệm

### Slot API
Bảng: Slot | Props được expose | Mô tả

### State Cục bộ
Biến ref/reactive cần và mục đích của chúng

### Phụ thuộc Store
Pinia store nào cần và dữ liệu nào được đọc/ghi

### Template Outline
Skeleton cấu trúc HTML với điều kiện trạng thái

### Test Case
Danh sách test case task-executor phải implement

### Ghi chú Accessibility
Điều hướng bàn phím, ARIA roles, quản lý focus

---

## Kết thúc

Kết thúc spec bằng:
> "Spec hoàn chỉnh. Yêu cầu tôi implement component này, hoặc dùng task executor."
