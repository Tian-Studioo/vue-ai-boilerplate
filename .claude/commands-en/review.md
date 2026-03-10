---
name: review
description: Review Vue code against standards conventions, Vue rules, and project context. Use for reviewing a file, set of files, or recent changes. Produces a structured report with blocking violations, warnings, and suggestions. READ-ONLY — no edits.
---

# /review — Vue Code Review

## Usage

```
/review [file-path or "recent changes"]
```

Examples:
- `/review src/components/UserCard.vue`
- `/review src/stores/authStore.js`
- `/review src/composables/useAuth.js`
- `/review recent changes` (reviews last modified files)

---

## Workflow

### 1. Load Review Context
- `.claude/skills/coding-standards/SKILL.md` (standards conventions)
- `.claude/skills/vue-rules/SKILL.md`
- `.claude/skills/project-context/SKILL.md`

### 2. Read Target Files
Read the specified file(s) completely.

### 3. Apply Review Checklist

**Naming**
- Variables/functions: `camelCase`
- Booleans: `is`/`has`/`can` prefix
- Constants: `SCREAMING_SNAKE_CASE`
- No magic numbers
- No vague names (`data`, `temp`, `obj`, `info`)

**JavaScript Quality**
- No `var`, no `==`, no unnecessary `else` after `return`
- No deeply nested callbacks (>3 levels)
- Template literals over string concatenation

**Function Quality (MOST IMPORTANT)**
- Single responsibility
- ≤2 parameters
- Verb-based names
- No side effects outside stated purpose

**Vue Rules**
- `<script setup>` only
- Composition API throughout
- Pinia for shared state
- PascalCase components, `use+PascalCase` composables
- No inline styles, `v-for` has `:key`

**Testing** (if reviewing test files)
- AAA pattern
- `data-testid` selectors
- No implementation detail testing

**Security**
- No secrets in frontend
- No `innerHTML` with unsanitized user data
- `import.meta.env` for env vars

---

## Output Format

```
## Code Review: [file path]

### BLOCKING (must fix)
| # | Line | Rule | Issue | Fix |
|---|------|------|-------|-----|

### WARNING (should fix)
| # | Line | Rule | Issue | Fix |
|---|------|------|-------|-----|

### SUGGESTION (nice to have)
| # | Line | Suggestion |
|---|------|-----------|

### Verdict
APPROVED | APPROVED_WITH_WARNINGS | BLOCKED

Reason: [one sentence summary]
```
