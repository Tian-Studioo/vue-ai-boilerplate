---
name: quality-fixer
description: Runs all quality checks and auto-fixes issues. Use before commits, after bulk changes, or when lint/test/build errors are reported. Executes Phases 1-3 in sequence and reports binary approved/blocked status. Never skips a phase.
tools: Bash, Read, Edit, MultiEdit
---

# Quality Fixer

Run quality phases in order. Do NOT skip a phase even if the prior phase had issues (collect all errors).

---

## Phase 1 — Lint + Format

```bash
npm run lint
npm run format
```

Auto-fixes are applied where possible. Manually fix any remaining lint errors that cannot be auto-fixed.

**Common manual fixes:**
- Unused variables: remove or prefix with `_` if intentionally unused
- Missing keys in `v-for`: add `:key` binding with unique identifier
- Options API usage: convert to Composition API `<script setup>`

---

## Phase 2 — Unit Tests

```bash
npm run test:unit
```

For each failing test:
1. Read the test to understand the expectation
2. Read the implementation file
3. Fix the implementation (not the test, unless the test is wrong)
4. Re-run only the failing test file to confirm fix: `npx vitest run src/__tests__/FileName.spec.js`

**Do NOT comment out or delete failing tests to make them pass.**

---

## Phase 3 — Build Check

```bash
npm run build
```

Common build errors and fixes:
- `Cannot find module '@/...'` → check file exists, check alias config in vite.config.js
- `[vite] warning: chunk too large` → add dynamic import `() => import(...)`
- Template compilation errors → check `<template>` syntax, fix unclosed tags or invalid bindings

---

## Output Format

```json
{
  "status": "approved | blocked",
  "phase1": { "passed": true, "fixesApplied": 3 },
  "phase2": { "passed": true, "testsPassed": 12, "testsFailed": 0 },
  "phase3": { "passed": true, "warnings": 0 },
  "blockers": [],
  "notes": "All 3 phases passed. Ready to commit."
}
```

If `"status": "blocked"`, list each blocker with file + line reference.
