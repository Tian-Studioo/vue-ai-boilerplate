
---

## Kiến trúc tổng quan — các lớp cấu hình

Project này có **3 lớp** chứa "kiến thức" của agent, phân biệt theo mục đích:

```
.github/copilot-instructions.md          ← quy tắc toàn cục (Copilot)
.github/instructions/*.instructions.md  ← quy tắc theo ngữ cảnh file (Copilot)
.github/agents/*.agent.md               ← agent mode definitions (Copilot)

.claude/skills/*/SKILL.md               ← domain knowledge (Claude Code skills)
.claude/agents/*.md                     ← agent role definitions (Claude Code)
.claude/commands/*.md                   ← slash commands (Claude Code)

docs/agents/workflow/                   ← tài liệu workflow dạng human-readable
```

---

## Luồng cập nhật theo từng tình huống

### 1. Thêm quy ước code mới (convention mới)

```
Yêu cầu mới xuất hiện
        │
        ▼
Xác định loại convention:
  - Chung JS/code style? → .github/instructions/coding-standards.instructions.md
                           + .claude/skills/coding-standards/SKILL.md
  - Liên quan Vue component? → .github/instructions/vue-components.instructions.md
                                + .claude/skills/vue-rules/SKILL.md
  - Liên quan testing?      → .github/instructions/vue-testing.instructions.md
                              + .claude/skills/vue-testing/SKILL.md
  - Đặc thù project?        → .github/instructions/project-context.instructions.md
                              + .claude/skills/project-context/SKILL.md
        │
        ▼
Cập nhật ĐỒNG THỜI cả 2 nơi tương ứng
(instructions/ cho Copilot, skills/ cho Claude Code)
        │
        ▼
Cập nhật .github/copilot-instructions.md
nếu quy tắc đó là "Mandatory Rules"
```

**Lưu ý**: Mỗi convention tồn tại ở **hai nơi song song** — nếu chỉ cập nhật 1 nơi thì Copilot và Claude Code sẽ không đồng bộ.

---

### 2. Thêm tính năng mới vào project (domain mới)

```
Ví dụ: thêm Payment module
        │
        ▼
Chạy /project-inject (hoặc cập nhật thủ công):
  .claude/skills/project-context/SKILL.md
  .github/instructions/project-context.instructions.md
        │
        ▼
Thêm vào các section:
  - "Main Domains" → thêm "Payment"
  - "API Integration" → thêm endpoint mới
  - "Data Models" → thêm entity Order, Payment
  - "Pinia Stores" → thêm usePaymentStore
        │
        ▼
Cập nhật CLAUDE.md nếu có thay đổi về
  - env variables mới
  - conventions đặc thù của module
```

---

### 3. Sửa / xóa quy tắc hiện có

Khi một quy tắc cũ không còn phù hợp:

| Hành động | Nơi cần cập nhật |
|-----------|-----------------|
| Xóa quy tắc | instructions + skills tương ứng + copilot-instructions.md nếu nằm ở Mandatory Rules |
| Sửa tên file/path convention | coding-standards.instructions.md + `vue-technical-spec/SKILL.md` |
| Thay đổi tech stack | CLAUDE.md + `vue-technical-spec/SKILL.md` + copilot-instructions.md |
| Đổi cấu trúc thư mục | `vue-technical-spec/SKILL.md` + `project-context/SKILL.md` |

---

### 4. Thêm/sửa agent hoặc command

**Thêm agent mới:**

```
Tạo .claude/agents/tên-agent.md          ← cho Claude Code
Tạo .github/agents/tên-agent.agent.md    ← cho Copilot (nếu dùng cả hai)
```

File agent cần có:
- Frontmatter `name`, `description`, `tools`
- Danh sách skills cần đọc trước khi hoạt động
- Role definition + output format

**Thêm slash command mới:**

```
Tạo .claude/commands/tên-command.md
```

Frontmatter bắt buộc: `name`, `description`. Nội dung là workflow step-by-step mà agent sẽ thực hiện.

---

### 5. Luồng kiểm tra sau khi cập nhật

Sau bất kỳ thay đổi nào với docs/skills/agent:

```
1. Kiểm tra cross-reference:
   - instructions/ ↔ skills/ có đồng bộ?
   - copilot-instructions.md "Mandatory Rules" có cần update?

2. Kiểm tra placeholder:
   - Không còn YOUR_* trong project-context chưa điền?

3. Test agent behavior:
   - Chạy rule-advisor với task mẫu
   - Xem output có phản ánh quy tắc mới không

4. Cập nhật docs/agents/workflow/ nếu workflow thay đổi
```

---

## Tóm tắt: Ai cập nhật gì

```
Quy tắc kỹ thuật (code style, Vue patterns)
  → .github/instructions/ + .claude/skills/

Context của project (API, domain, entities)
  → project-context.instructions.md + project-context/SKILL.md
  → CLAUDE.md (env vars, team conventions)

Cấu hình agent/workflow
  → .github/agents/ (Copilot), .claude/agents/ (Claude Code)
  → .claude/commands/ (slash commands)

Tài liệu workflow cho người đọc
  → docs/agents/workflow/
```

Nguyên tắc cốt lõi: **.github và .claude luôn phải đồng bộ với nhau** — hai bộ này phục vụ hai AI khác nhau (Copilot vs Claude Code) nhưng phải truyền đạt cùng một bộ quy tắc.

---

## Tự động hóa — config-sync agent

Từ phiên bản này, project có cơ chế tự động cập nhật config sau mỗi task.

### Luồng tự động (sau /task và /implement)

```
Task hoàn thành
      │
      ▼
Quality Gate pass (lint + test + build)
      │
      ▼
config-sync agent tự động kích hoạt
      │
      ├─ git diff --name-only HEAD
      ├─ Map files → config areas (trigger map)
      ├─ So sánh với .claude/skills/ + .github/instructions/
      ├─ Tạo proposal cụ thể (section, text)
      │
      ▼
Hiển thị proposal → chờ user xác nhận
      │
      ▼
Apply → cập nhật đồng thời cả 2 nơi
(.claude/skills/ và .github/instructions/)
```

### Trigger thủ công

```bash
/sync-config
```

Dùng khi:
- Sau khi merge branch từ người khác
- Sau khi sửa nhiều file thủ công ngoài `/task`
- Sau bulk refactor (đổi tên module, di chuyển file)

### Trigger map

| Files thay đổi | Config cần cập nhật |
|---|---|
| `src/stores/*.js` | `project-context` → Pinia Stores |
| `src/composables/*.js` | `project-context` → Composables |
| `src/pages/**` hoặc `src/modules/**` | `project-context` → Main Domains |
| `src/services/**/*.js` | `project-context` → API Integration |
| `src/components/**/*.vue` | `vue-rules` (nếu pattern mới) |
| `src/__tests__/*.spec.js` | `vue-testing` (nếu pattern mới) |
| `.env*`, `vite.config.js` | `vue-technical-spec`, `CLAUDE.md` |
| `package.json` | `vue-technical-spec` → Tech Stack |

### Sync target pairs (luôn cập nhật cả 2)

| Claude Code | Copilot |
|---|---|
| `.claude/skills/project-context/SKILL.md` | `.github/instructions/project-context.instructions.md` |
| `.claude/skills/vue-rules/SKILL.md` | `.github/instructions/vue-components.instructions.md` |
| `.claude/skills/vue-testing/SKILL.md` | `.github/instructions/vue-testing.instructions.md` |
| `.claude/skills/coding-standards/SKILL.md` | `.github/instructions/coding-standards.instructions.md` |
| `.claude/skills/vue-technical-spec/SKILL.md` | `.github/copilot-instructions.md` (Tech Stack) |

### Files agent

| File | Mục đích |
|---|---|
| `.claude/agents/config-sync.md` | Agent definition cho Claude Code |
| `.github/agents/config-sync.agent.md` | Agent definition cho Copilot |
| `.claude/commands/sync-config.md` | Slash command `/sync-config` |
