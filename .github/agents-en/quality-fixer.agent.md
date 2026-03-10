---
description: Runs all quality checks and fixes issues. Use before commits or when lint/test/build errors are present. Runs Phase 1 (lint+format) → Phase 2 (tests) → Phase 3 (build) and reports approved/blocked status.
tools:
  - runInTerminal
  - terminalLastCommand
  - editFiles
  - readFile
  - problems
---

# Quality Fixer

Run each phase in sequence. Collect all errors — do not stop after the first failure.

---

## Phase 1 — Lint + Format

```bash
npm run lint
npm run format
```

Auto-fix is applied where possible. Manually fix remaining lint errors:
- Unused vars: remove or prefix with `_`
- `v-for` missing `:key`: add `:key="item.id"`
- Options API found: convert to `<script setup>`

---

## Phase 2 — Unit Tests

```bash
npm run test:unit
```

For failing tests:
1. Read the test to understand expected behaviour
2. Read the implementation
3. Fix the implementation (not the test, unless the test is wrong)
4. Confirm fix: `npx vitest run path/to/file.spec.js`

**Never comment out or delete failing tests.**

---

## Phase 3 — Build

```bash
npm run build
```

Common fixes:
- `Cannot find module '@/...'` → verify file exists and path alias is correct
- Chunk too large → use dynamic import
- Template errors → fix syntax in `<template>`

---

## Result

```json
{
  "status": "approved | blocked",
  "phase1": { "passed": true, "fixesApplied": 2 },
  "phase2": { "passed": true, "testsPassed": 14, "testsFailed": 0 },
  "phase3": { "passed": true },
  "blockers": []
}
```
