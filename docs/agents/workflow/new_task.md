
---

## Luồng Issue → PR

```
Issue
  │
  ▼
[1] Đọc issue + chọn command
  │
  ▼
[2] Load context (skills)
  │
  ▼
[3] Rule Advisor phân tích
  │  (chờ xác nhận của user)
  ▼
[4] Lên plan (danh sách tasks)
  │  (chờ xác nhận của user)
  ▼
[5] Task Executor: Red → Green → Refactor  (lặp N task)
  │
  ▼
[6] Quality Fixer: lint + test + build
  │
  ▼
[7] Code Review
  │
  ▼
[8] git commit + push + mở PR
  │
  ▼
[9] CI chạy tự động (GitHub Actions)
```

---

### Bước 1 — Đọc issue, chọn command

| Loại issue | Command dùng |
|------------|-------------|
| Tính năng mới, phức tạp (nhiều file) | `/implement` |
| Bug fix hoặc task nhỏ (1–3 file) | `/task` |
| Cần debug trước | `/diagnose` |

**Ví dụ issue:**
> "Thêm tính năng hiển thị avatar người dùng trong header. Avatar lấy từ `user.avatarUrl`, nếu không có thì hiện chữ cái đầu tên."

→ Chọn `/implement` vì cần component mới + cập nhật header + test.

---

### Bước 2 — Load context (tự động)

Agent đọc tuần tự 5 skill files:

```
.claude/skills/coding-standards/SKILL.md   → naming, JS rules
.claude/skills/vue-rules/SKILL.md          → Vue patterns
.claude/skills/vue-testing/SKILL.md        → test conventions
.claude/skills/vue-technical-spec/SKILL.md → Vite, Pinia, Router config
.claude/skills/project-context/SKILL.md   → thông tin domain cụ thể của project
```

Nếu `project-context` còn `YOUR_*` placeholder → agent dừng lại, yêu cầu chạy `project-inject` trước.

---

### Bước 3 — Rule Advisor phân tích (read-only)

`rule-advisor` agent đọc toàn bộ skills rồi trả về báo cáo:

```
## Requirement Analysis
- Tạo component UserAvatar.vue (hiển thị ảnh hoặc initials)
- Cập nhật AppHeader.vue để dùng component mới
- useAuthStore đã có user.avatarUrl — không cần store mới

## Recommended Approach
- Pattern: Presentational component (nhận props, không access store trực tiếp)
- File: src/components/common/UserAvatar.vue
- Props: { avatarUrl: String, fullName: String }

## Applicable Convention Points
- coding-standards: Boolean prop đặt tên isXxx — không áp dụng ở đây
- vue-rules: <script setup> only, PascalCase component name ✓
- vue-testing: test fallback initials khi avatarUrl rỗng

## Risks & Warnings
- Không dùng v-html với avatarUrl (XSS risk nếu URL có script)
- Không put style inline — dùng scoped CSS

## Test Plan
- Unit: renders avatar img khi có URL
- Unit: renders initials khi không có URL
- Unit: initials lấy từ chữ cái đầu mỗi từ trong fullName

Ready to implement. Use /implement or /task to start.
```

→ **Chờ user xác nhận** trước khi tiếp tục.

---

### Bước 4 — Lên Implementation Plan

```
## Implementation Plan

### Task 1: Tạo UserAvatar.vue
- Files: src/components/common/UserAvatar.vue (NEW)
         src/__tests__/UserAvatar.spec.js (NEW)
- Approach: Presentational component, prop-driven
- Tests: renders img, renders initials fallback

### Task 2: Tích hợp vào AppHeader.vue
- Files: src/components/layout/AppHeader.vue (EDIT)
- Approach: Import UserAvatar, truyền props từ useAuthStore
- Tests: cập nhật AppHeader.spec.js

Total: 3 files, 2 tasks
```

→ **Chờ user xác nhận** ("Proceed?" / "YES").

---

### Bước 5 — Task Executor: Red → Green → Refactor

Lặp lại cho mỗi task:

**Task 1 — UserAvatar.vue**

**🔴 Red: Viết test trước (test sẽ fail)**
```js
// src/__tests__/UserAvatar.spec.js
import { mount } from '@vue/test-utils'
import UserAvatar from '@/components/common/UserAvatar.vue'

describe('UserAvatar', () => {
  it('renders avatar image when avatarUrl is provided', () => {
    const wrapper = mount(UserAvatar, {
      props: { avatarUrl: 'https://example.com/photo.jpg', fullName: 'Nguyen Van A' }
    })
    expect(wrapper.find('[data-testid="avatar-img"]').exists()).toBe(true)
    expect(wrapper.find('[data-testid="avatar-initials"]').exists()).toBe(false)
  })

  it('renders initials when avatarUrl is empty', () => {
    const wrapper = mount(UserAvatar, {
      props: { avatarUrl: '', fullName: 'Nguyen Van A' }
    })
    expect(wrapper.find('[data-testid="avatar-initials"]').text()).toBe('NV')
  })
})
```
→ Chạy `npx vitest run src/__tests__/UserAvatar.spec.js` → **FAIL** (file chưa tồn tại) ✓

**🟢 Green: Implement đủ để pass**
```vue
<!-- src/components/common/UserAvatar.vue -->
<script setup>
const props = defineProps({
  avatarUrl: { type: String, default: '' },
  fullName:  { type: String, required: true },
})

const computeInitials = (name) => {
  return name
    .split(' ')
    .slice(0, 2)
    .map((word) => word[0].toUpperCase())
    .join('')
}
</script>

<template>
  <div class="user-avatar">
    <img
      v-if="avatarUrl"
      data-testid="avatar-img"
      :src="avatarUrl"
      :alt="fullName"
      class="user-avatar__img"
    />
    <span
      v-else
      data-testid="avatar-initials"
      class="user-avatar__initials"
    >
      {{ computeInitials(fullName) }}
    </span>
  </div>
</template>

<style scoped>
.user-avatar { /* ... */ }
.user-avatar__img { width: 32px; height: 32px; border-radius: 50%; }
.user-avatar__initials { font-weight: 600; }
</style>
```
→ Chạy lại test → **PASS** ✓

**🔵 Refactor:** Review lại tên biến, xoá duplication nếu có → test vẫn pass ✓

**Mini quality check sau mỗi task:**
```bash
npm run lint          # auto-fix
npm run test:unit -- --run
```

---

### Bước 6 — Quality Fixer (toàn bộ)

Sau khi tất cả tasks xong, `quality-fixer` chạy 3 phase:

```bash
# Phase 1
npm run lint && npm run format

# Phase 2
npm run test:unit

# Phase 3
npm run build
```

Output:
```json
{
  "status": "approved",
  "phase1": { "passed": true, "fixesApplied": 1 },
  "phase2": { "passed": true, "testsPassed": 14, "testsFailed": 0 },
  "phase3": { "passed": true, "warnings": 0 },
  "notes": "All 3 phases passed. Ready to commit."
}
```

Nếu `"status": "blocked"` → agent tự fix lỗi rồi chạy lại, không báo xong cho đến khi approved.

---

### Bước 7 — Code Review

```
/review src/components/common/UserAvatar.vue
```

`code-reviewer` agent trả về:
```
## Code Review: UserAvatar.vue

### BLOCKING (must fix)
(none)

### WARNING
| # | Line | Rule          | Issue                        | Fix                |
|---|------|---------------|------------------------------|--------------------|
| 1 | 32   | no-magic-size | Hardcoded 32px               | Extract to --avatar-size CSS var |

### SUGGESTIONS
- Consider adding PropType validation for fullName (non-empty string)

### VERDICT: ✓ Approved with 1 warning
```

---

### Bước 8 — Commit + Push + Mở PR

```bash
git checkout -b feat/user-avatar

git add src/components/common/UserAvatar.vue \
        src/components/layout/AppHeader.vue \
        src/__tests__/UserAvatar.spec.js

git commit -m "feat: add UserAvatar component with initials fallback

- Presentational component, props: avatarUrl + fullName
- Initials extracted from first 2 words of fullName
- Integrated into AppHeader
- 5 unit tests, all passing"

git push origin feat/user-avatar
```

Mở PR trên GitHub:
```
Title:  feat: add UserAvatar component with initials fallback
Base:   develop
Body:   Closes #42

## Changes
- NEW src/components/common/UserAvatar.vue
- NEW src/__tests__/UserAvatar.spec.js
- EDIT src/components/layout/AppHeader.vue

## Test Results
14 tests passing, 0 failing
Lint: passed | Build: passed
```

---

### Bước 9 — CI chạy tự động

Khi PR được tạo, ci.yml trigger:

```yaml
on:
  pull_request:
    branches: [main, develop]   # ← kích hoạt tại đây

jobs:
  quality:
    steps:
      - npm ci
      - npm run lint       # ← chạy lại độc lập với máy local
      - npm run test:unit
      - npm run build
```

CI xanh → PR sẵn sàng review và merge.

---

### Tóm tắt luồng

```
Issue nhận vào
↓
/implement  →  Load 5 skills
↓
rule-advisor   →  phân tích + xác nhận
↓
Lập plan N tasks  →  xác nhận
↓
task-executor (mỗi task):
    Red (viết test fail)
    → Green (implement pass)
    → Refactor
    → mini lint + test
↓
quality-fixer: lint + test + build  →  approved
↓
/review  →  no blockers
↓
git commit + push + PR
↓
CI (GitHub Actions)  →  xanh
```

**2 điểm chờ user xác nhận bắt buộc:** sau `rule-advisor` (approach) và sau plan (scope). Mọi bước còn lại agent tự chạy.