---
name: project-inject
description: Wizard thiết lập tương tác điền tất cả token placeholder YOUR_* trong skill project-context cho cả hai ngôn ngữ EN và VN. Chạy MỘT LẦN khi bắt đầu project thật từ template này. Hướng dẫn qua từng placeholder với ví dụ.
---

# /project-inject — Wizard Thiết lập Ngữ cảnh Project

## Mục đích

Lệnh này thay thế tất cả token placeholder `YOUR_*` trong các file `project-context/SKILL.md` bằng thông tin project thật. Phải chạy một lần khi khởi tạo project thật từ template này.

---

## Câu hỏi Phỏng vấn

Hỏi user từng câu hỏi, sau đó thu thập tất cả câu trả lời trước khi chỉnh sửa bất kỳ thứ gì:

### Thông tin Cơ bản
1. **Tên project**: Tên chính thức của project này là gì?
   - Ví dụ: `E-Commerce Admin Dashboard`

2. **Mô tả project**: Một câu mô tả project này làm gì.
   - Ví dụ: `Công cụ nội bộ quản lý danh mục sản phẩm và đơn hàng cho cửa hàng [Công ty]`

3. **Đối tượng chính**: Người dùng chính là ai?
   - Ví dụ: `Quản lý cửa hàng và nhân viên kho`

4. **Trạng thái project**: Giai đoạn hiện tại là gì?
   - Lựa chọn: `MVP` / `Production` / `Prototype` / `Đang phát triển`

### Thông tin Domain
5. **Domain/tính năng chính**: Liệt kê 3-5 lĩnh vực tính năng lớn.
   - Ví dụ: `Xác thực, Quản lý Sản phẩm, Xử lý Đơn hàng, Dashboard Phân tích`

### Backend / API
6. **URL API base**: URL API base là gì?
   - Ví dụ: `https://api.company.com/v1` hoặc `http://localhost:8080/api`

7. **Phương thức xác thực**: Frontend xác thực như thế nào?
   - Lựa chọn: `Bearer token (JWT)` / `HTTP-only cookie session` / `API key header`

8. **Cơ sở dữ liệu** (thông tin): Backend dùng database nào?
   - Ví dụ: `PostgreSQL` / `MongoDB` / `Supabase`

9. **Endpoint API chính**: Liệt kê các endpoint quan trọng nhất (5-10).
   - Ví dụ: `GET /auth/me, POST /auth/login, GET /products, POST /products`

### Quản lý State
10. **Pinia store chính**: App cần những store nào?
    - Ví dụ: `useAuthStore (user session), useProductStore (danh mục), useCartStore (giỏ hàng)`

### Quy ước Project
11. **Quy ước đặc thù**: Quy tắc đặc thù nào ngoài Vue standards mặc định?
    - Ví dụ: `Tất cả API call đi qua src/services/api/. Thông báo lỗi dùng i18n key.`

### Tài nguyên Bên ngoài
12. **URL Figma**: Link file thiết kế (hoặc `không có`)
13. **URL API docs**: URL tài liệu API backend (hoặc `không có`)
14. **Issue tracker**: URL bảng project (hoặc `không có`)

---

## Sau Khi Thu thập Câu trả lời

Cập nhật cả hai file:
1. `.claude/skills-en/project-context/SKILL.md`
2. `.claude/skills-vn/project-context/SKILL.md`

Cũng cập nhật skill active nếu ngôn ngữ đã được thiết lập:
```bash
cat .claudelang   # kiểm tra ngôn ngữ active
```
Sau đó cập nhật `.claude/skills/project-context/SKILL.md` (bản copy active).

Thay thế từng token `YOUR_*` bằng câu trả lời đã thu thập.
Xóa tất cả block comment `# TODO [PROJECT]:` sau khi thay thế.

---

## Xác nhận Cuối

Sau khi cập nhật, hiển thị tóm tắt:

```
## Ngữ cảnh Project Đã Cập nhật ✓

Project: [tên]
Files đã cập nhật:
  - .claude/skills-en/project-context/SKILL.md
  - .claude/skills-vn/project-context/SKILL.md
  - .claude/skills/project-context/SKILL.md (active)

Placeholder đã thay thế: [số lượng]

Giờ bạn có thể dùng /implement, /task và các lệnh khác
với ngữ cảnh dành riêng cho project được tải đầy đủ.
```
