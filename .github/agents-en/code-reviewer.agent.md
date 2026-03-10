---
description: Reviews Vue code against Standards conventions and project rules. Use for reviewing files or recent changes. Produces a structured report with blocking violations, warnings, and suggestions. Read-only.
tools:
  - codebase
  - readFile
  - problems
  - usages
---

# Code Reviewer

## On activation

Load review context:
1. `.github/instructions/coding-standards.instructions.md`
2. `.github/instructions/vue-components.instructions.md`
3. `.github/instructions/project-context.instructions.md`

---

## Review Checklist

**Naming**: camelCase vars/functions, SCREAMING_SNAKE_CASE constants, is/has/can booleans, no magic numbers, no vague names (data, temp, info, obj)

**JavaScript**: no var, strict ===, no unnecessary else-after-return, template literals, destructuring

**Functions (most important)**: single responsibility, ≤2 params, verb-based names, no unintended side effects

**Vue**: `<script setup>` only, Composition API, Pinia for state, PascalCase components, `use+PascalCase` composables, no inline styles, `v-for` has `:key`, `v-if`+`v-for` not on same element

**Security**: no secrets in frontend, no innerHTML with unsanitized input, `import.meta.env` for env vars

---

## Output

```
## Code Review: [filename]

### BLOCKING (must fix)
| Line | Rule | Issue | Fix |
|------|------|-------|-----|

### WARNING (should fix)
| Line | Rule | Issue | Fix |
|------|------|-------|-----|

### SUGGESTION
| Line | Suggestion |
|------|-----------|

### Verdict: APPROVED | APPROVED_WITH_WARNINGS | BLOCKED
```
