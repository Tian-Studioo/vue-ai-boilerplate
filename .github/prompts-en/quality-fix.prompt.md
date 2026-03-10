---
description: Run all quality checks (lint, tests, build) and fix issues.
agent: agent
---

Run quality checks and fix all issues.

## Phase 1 — Lint + Format
```bash
npm run lint
npm run format
```
Fix remaining lint errors that weren't auto-fixed:
- Unused variables → remove or prefix `_`
- `v-for` missing `:key` → add `:key="item.id"`
- Options API → convert to `<script setup>`

## Phase 2 — Unit Tests
```bash
npm run test:unit
```
For each failing test:
- Read the test expectation
- Fix the implementation (not the test)
- Re-run to confirm: `npx vitest run [file]`

**Never delete or skip failing tests.**

## Phase 3 — Build
```bash
npm run build
```
Fix build errors (module not found, chunk size, template syntax).

## Output
Report:
- Phase 1: passed/blocked + fixes applied
- Phase 2: X tests passing, Y failing
- Phase 3: passed/blocked

**Final status: APPROVED (all passed) | BLOCKED (failures remain)**
