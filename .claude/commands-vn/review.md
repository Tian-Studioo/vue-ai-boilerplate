---
name: review
description: Review code Vue dựa trên quy ước chung, quy tắc Vue và ngữ cảnh project. Dùng để review file, tập hợp file hoặc thay đổi gần đây. Tạo báo cáo có cấu trúc với vi phạm chặn, cảnh báo và gợi ý. CHỈ ĐỌC — không chỉnh sửa.
---

# /review — Code Review Vue

## Cách dùng

```
/review [đường dẫn file hoặc "thay đổi gần đây"]
```

Ví dụ:
- `/review src/components/UserCard.vue`
- `/review src/stores/authStore.js`
- `/review src/composables/useAuth.js`
- `/review thay đổi gần đây` (review các file vừa chỉnh sửa)

---

## Quy trình

### 1. Tải Ngữ cảnh Review
- `.claude/skills/coding-standards/SKILL.md`
- `.claude/skills/vue-rules/SKILL.md`
- `.claude/skills/project-context/SKILL.md`

### 2. Đọc File Mục tiêu
Đọc toàn bộ (các) file được chỉ định.

### 3. Áp dụng Checklist Review

**Đặt tên**
- Biến/hàm: `camelCase`
- Boolean: tiền tố `is`/`has`/`can`
- Hằng số: `SCREAMING_SNAKE_CASE`
- Không có magic number
- Không có tên mơ hồ (`data`, `temp`, `obj`, `info`)

**Chất lượng JavaScript**
- Không `var`, không `==`, không `else` không cần thiết sau `return`
- Không lồng callback sâu (>3 cấp)
- Template literal thay vì nối string

**Chất lượng Hàm (QUAN TRỌNG NHẤT)**
- Chịu trách nhiệm đơn
- ≤2 tham số
- Tên dựa trên động từ
- Không có side effect ngoài mục đích đã khai báo

**Quy tắc Vue**
- Chỉ `<script setup>`
- Composition API xuyên suốt
- Pinia cho shared state
- PascalCase component, composable `use+PascalCase`
- Không inline style, `v-for` có `:key`

**Testing** (khi review file test)
- Pattern AAA
- Selector `data-testid`
- Không test implementation detail

**Bảo mật**
- Không có secret trong frontend
- Không có `innerHTML` với dữ liệu người dùng chưa sanitize
- `import.meta.env` cho env vars

---

## Định dạng Output

```
## Code Review: [đường dẫn file]

### CHẶN (phải sửa)
| # | Dòng | Quy tắc | Vấn đề | Sửa |
|---|------|---------|--------|-----|

### CẢNH BÁO (nên sửa)
| # | Dòng | Quy tắc | Vấn đề | Sửa |
|---|------|---------|--------|-----|

### GỢI Ý (tốt nếu có)
| # | Dòng | Gợi ý |
|---|------|-------|

### Kết luận
APPROVED | APPROVED_WITH_WARNINGS | BLOCKED

Lý do: [tóm tắt một câu]
```
