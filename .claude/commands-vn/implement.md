---
name: implement
description: Điều phối implement hoàn chỉnh. Chạy toàn bộ quy trình: đánh giá tình huống → rule-advisor → thiết kế → lên kế hoạch → task-executor → quality-fixer → báo cáo sẵn sàng commit. Dùng cho tính năng mới hoặc thay đổi phức tạp cần quy trình đầu cuối.
---

# /implement — Quy trình Implement Hoàn chỉnh

## Bước 1: Đánh giá Tình huống

Trước khi bắt đầu, trả lời:
1. Có kế hoạch hoặc spec đã viết để theo không? (kiểm tra skill project-context hoặc file kế hoạch)
2. Đây là tính năng mới hay bug fix?
3. Có pattern tương tự trong codebase để tham khảo không?

Chạy grep nhanh để hiểu pattern hiện tại:
```bash
grep -r "keyword-liên-quan" src/ --include="*.vue" --include="*.js" -l
```

---

## Bước 2: Tải Toàn bộ Ngữ cảnh

Tải skills theo thứ tự:
1. `.claude/skills/coding-standards/SKILL.md`
2. `.claude/skills/vue-rules/SKILL.md`
3. `.claude/skills/vue-testing/SKILL.md`
4. `.claude/skills/vue-technical-spec/SKILL.md`
5. `.claude/skills/project-context/SKILL.md`

**DỪNG nếu project-context có placeholder YOUR_* chưa được thay thế.** Chạy `/project-inject` trước.

---

## Bước 3: Giai đoạn Rule Advisor

Áp dụng phân tích rule-advisor:
- Phân tích yêu cầu (chính xác cái gì đang được xây dựng)
- Tiếp cận và pattern được khuyến nghị
- Danh sách quy tắc quy ước áp dụng
- Rủi ro và cảnh báo
- Test plan

**Trình bày phân tích cho user. Chờ xác nhận trước khi tiếp tục.**

---

## Bước 4: Thiết kế & Lập kế hoạch

Chia implementation thành các task:

```markdown
## Kế hoạch Implementation

### Task 1: [tên]
- File cần tạo/chỉnh sửa: [danh sách]
- Tiếp cận: [mô tả ngắn gọn]
- Test cần viết: [danh sách]

### Task 2: [tên]
...
```

**Nếu kế hoạch có 5+ task, trình bày cho user và hỏi về review scope.**

---

## Bước 5: Thực thi Tasks

Với mỗi task trong kế hoạch:

1. Áp dụng quy trình task-executor (Red → Green → Refactor)
2. Đánh dấu task hoàn thành: `[x] Task N: [tên]`
3. Chạy kiểm tra chất lượng nhỏ sau mỗi task:
   ```bash
   npm run lint
   npm run test:unit -- --run
   ```
4. Nếu kiểm tra thất bại → sửa trước khi chuyển task tiếp theo

**Trigger dừng tự động:**
- 5+ file thay đổi trong một task → split task
- Cùng lỗi xuất hiện 2 lần → báo cáo cho user
- Implementation lệch khỏi kế hoạch → tạm dừng và báo cáo

---

## Bước 6: Quality Gate Cuối

Sau khi tất cả task hoàn thành:

```bash
npm run lint
npm run format
npm run test:unit
npm run build
```

Áp dụng quality-fixer nếu có thất bại.

---

## Bước 7: Báo cáo Sẵn sàng Commit

```markdown
## Implementation Hoàn thành

### Tóm tắt
[Mô tả ngắn gọn những gì đã xây dựng]

### File Đã Thay đổi
- `src/components/FeatureName.vue` — MỚI: component tính năng
- `src/stores/featureStore.js` — MỚI: Pinia store
- `src/__tests__/FeatureName.spec.js` — MỚI: 8 unit test

### Tests
- Unit: 8 thêm mới, 0 thất bại
- Lint: passed
- Build: passed

### Tuân thủ Quy ước
- Áp dụng quy tắc đặt tên ✓
- Dùng <script setup> Composition API ✓
- TDD: test viết trước implementation ✓

### Bước Tiếp theo
- [ ] Chạy E2E tests: `npm run test:e2e`
- [ ] Kiểm tra trên browser: `npm run dev`
```
