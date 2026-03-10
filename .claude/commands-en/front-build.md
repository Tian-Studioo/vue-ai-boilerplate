---
name: front-build
description: Execute implementation from an existing written plan. Use when a plan document already exists (from /implement planning phase or a manually written plan). Reads the plan, executes each task in sequence, and updates plan with [x] checkmarks.
---

# /front-build — Execute From Plan

## Purpose

Given an existing plan document, execute all tasks in it sequentially. This command is the "execution only" phase when planning is already done.

---

## Usage

```
/front-build [path-to-plan-file]
```

Or if the plan is inline in the conversation:
```
/front-build (plan is above)
```

---

## Workflow

### 1. Read the Plan
Parse all tasks from the plan. Identify:
- Uncompleted tasks: `- [ ]` or no checkbox
- Already completed tasks: `- [x]` (skip these)
- Task dependencies (execute in order)

### 2. Load Skills
- `.claude/skills/coding-standards/SKILL.md`
- `.claude/skills/vue-rules/SKILL.md`
- `.claude/skills/vue-testing/SKILL.md`
- `.claude/skills/project-context/SKILL.md`

### 3. For Each Pending Task

Apply TDD cycle:
1. Write test → verify it fails
2. Implement → verify test passes
3. Refactor → verify test still passes

Mark the task complete in the plan:
```
- [ ] Create UserCard component   →   - [x] Create UserCard component
```

Mini quality check after each task:
```bash
npm run lint
npx vitest run [changed-test-file]
```

### 4. Final Quality Gate
After all tasks complete:
```bash
npm run lint
npm run format
npm run test:unit
npm run build
```

---

## Auto-Stop Triggers

Same as `/implement`:
- 5+ file changes for one task → split and report
- Same error twice → escalate
- Plan task is ambiguous or contradictory → stop and ask for clarification

---

## Output

After completing all tasks:

```
## Build Complete

Plan executed: [plan file or description]
Tasks completed: 5/5

### Summary
[what was built]

### Quality Gate
- Lint: ✓
- Tests: ✓ (12 passing)
- Build: ✓
```
