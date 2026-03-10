---
name: task
description: Execute a single, precisely defined task with full skill precision. Use when you have a clear, bounded task (one component, one composable, one fix) that doesn't need the full implement workflow. Loads all skills, applies TDD, runs quality gate.
---

# /task — Single Task Executor

## Usage

```
/task [description of the single task]
```

Examples:
- `/task Create UserAvatar.vue component that displays user photo with fallback initials`
- `/task Add isLoading state to useAuthStore and expose it via computed`
- `/task Fix: ProductCard.vue shows stale price after store update`

---

## Workflow

### 1. Load Skills
- `.claude/skills/coding-standards/SKILL.md`
- `.claude/skills/vue-rules/SKILL.md`
- `.claude/skills/vue-testing/SKILL.md`
- `.claude/skills/project-context/SKILL.md`

### 2. Read Target Files
Read any file that will be created or modified. Understand existing patterns.

### 3. Check for Similar Code
```bash
grep -r "[relevant pattern]" src/ --include="*.vue" --include="*.js" -l
```
If 3+ similar implementations exist → create shared abstraction (Rule of Three).

### 4. TDD Cycle

**Red**: Write failing test first
```js
// src/__tests__/ComponentName.spec.js
describe('ComponentName', () => {
  it('does expected thing', () => {
    // test code — will fail until implementation exists
  })
})
```

**Green**: Implement minimum code to pass the test

**Refactor**: Remove duplication, improve clarity

### 5. Quality Gate
```bash
npm run lint && npm run test:unit && npm run build
```

### 6. Config Sync

After quality gate passes, invoke the **config-sync** agent:
- It detects what files were changed and maps them to config areas
- Proposes specific updates to `.claude/skills/` and `.github/instructions/`
- Waits for approval before writing
- If no config-relevant files changed → skips automatically

---

## Auto-Stop Rules

| Condition | Action |
|-----------|--------|
| More than 3 files need changing | Stop — suggest using `/implement` instead |
| Same error occurs twice | Stop — report root cause analysis to user |
| Task was unclear from the start | Stop — ask for clarification |

---

## Output

```
Task: [description]
Status: completed ✓

Files:
  NEW  src/components/UserAvatar.vue
  NEW  src/__tests__/UserAvatar.spec.js

Tests: 5 added, all passing
Lint: passed
Build: passed
```
