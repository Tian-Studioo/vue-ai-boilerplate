---
name: front-build
description: Thực thi implementation từ kế hoạch đã viết sẵn. Dùng khi tài liệu kế hoạch đã tồn tại (từ giai đoạn lên kế hoạch của /implement hoặc kế hoạch viết thủ công). Đọc kế hoạch, thực thi từng task tuần tự, cập nhật kế hoạch với dấu [x].
---

# /front-build — Thực thi Từ Kế hoạch

## Mục đích

Với tài liệu kế hoạch đã có, thực thi tất cả task trong đó theo thứ tự. Lệnh này là giai đoạn "chỉ thực thi" khi đã hoàn tất lên kế hoạch.

---

## Cách dùng

```
/front-build [đường dẫn file kế hoạch]
```

Hoặc nếu kế hoạch nằm inline trong conversation:
```
/front-build (kế hoạch ở trên)
```

---

## Quy trình

### 1. Đọc Kế hoạch
Parse tất cả task từ kế hoạch. Xác định:
- Task chưa hoàn thành: `- [ ]` hoặc không có checkbox
- Task đã hoàn thành: `- [x]` (bỏ qua các task này)
- Phụ thuộc task (thực thi theo thứ tự)

### 2. Tải Skills
- `.claude/skills/coding-standards/SKILL.md`
- `.claude/skills/vue-rules/SKILL.md`
- `.claude/skills/vue-testing/SKILL.md`
- `.claude/skills/project-context/SKILL.md`

### 3. Với Mỗi Task Chưa Hoàn thành

Áp dụng chu kỳ TDD:
1. Viết test → xác nhận thất bại
2. Implement → xác nhận test pass
3. Refactor → xác nhận test vẫn pass

Đánh dấu task hoàn thành trong kế hoạch:
```
- [ ] Tạo component UserCard   →   - [x] Tạo component UserCard
```

Kiểm tra chất lượng nhỏ sau mỗi task:
```bash
npm run lint
npx vitest run [file-test-đã-thay-đổi]
```

### 4. Quality Gate Cuối
Sau khi tất cả task hoàn thành:
```bash
npm run lint
npm run format
npm run test:unit
npm run build
```

---

## Trigger Dừng Tự động

Giống `/implement`:
- 5+ file thay đổi cho một task → split và báo cáo
- Cùng lỗi 2 lần → báo cáo
- Task kế hoạch không rõ ràng hoặc mâu thuẫn → dừng và hỏi làm rõ

---

## Output

Sau khi hoàn thành tất cả task:

```
## Build Hoàn thành

Kế hoạch thực thi: [file kế hoạch hoặc mô tả]
Tasks hoàn thành: 5/5

### Tóm tắt
[những gì đã xây dựng]

### Quality Gate
- Lint: ✓
- Tests: ✓ (12 passing)
- Build: ✓
```
