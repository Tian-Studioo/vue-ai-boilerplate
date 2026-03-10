---
name: implement
description: Full implementation orchestrator. Runs the complete workflow: situation assessment → rule-advisor → design → plan → task-executor → quality-fixer → commit-ready report. Use for new features or complex changes that need end-to-end workflow.
---

# /implement — Full Implementation Workflow

## Step 1: Situation Assessment

Before starting, answer:
1. Is there a written plan or spec to follow? (check project-context skill or any plan file)
2. Is this feature or a bug fix?
3. Are there existing similar patterns in the codebase to follow?

Run a quick grep to understand existing patterns:
```bash
grep -r "similar-keyword" src/ --include="*.vue" --include="*.js" -l
```

---

## Step 2: Load All Context

Load skills in order:
1. `.claude/skills/coding-standards/SKILL.md`
2. `.claude/skills/vue-rules/SKILL.md`
3. `.claude/skills/vue-testing/SKILL.md`
4. `.claude/skills/vue-technical-spec/SKILL.md`
5. `.claude/skills/project-context/SKILL.md`

**STOP if project-context has un-replaced YOUR_* placeholders.** Run `/project-inject` first.

---

## Step 3: Rule Advisor Phase

Apply rule-advisor analysis:
- Requirement analysis (what exactly is being built)
- Recommended approach + pattern
- List of applicable convention rules
- Risks & warnings
- Test plan

**Present analysis to user. Wait for confirmation before proceeding.**

---

## Step 4: Design & Planning

Break the implementation into tasks:

```markdown
## Implementation Plan

### Task 1: [name]
- Files to create/edit: [list]
- Approach: [brief description]
- Tests to write: [list]

### Task 2: [name]
...
```

**If plan has 5+ tasks, present to user and ask for scope review.**

---

## Step 5: Execute Tasks

For each task in the plan:

1. Apply task-executor workflow (Red → Green → Refactor)
2. Mark task complete: `[x] Task N: [name]`
3. Run mini quality check after each task:
   ```bash
   npm run lint
   npm run test:unit -- --run
   ```
4. If any check fails → fix before moving to next task

**Auto-stop triggers:**
- 5+ files changed in a single task → split task
- Same error appears twice → escalate to user
- Implementation deviates from plan → pause and report

---

## Step 6: Final Quality Gate

After all tasks complete:

```bash
npm run lint
npm run format
npm run test:unit
npm run build
```

Apply quality-fixer if any failures.

---

## Step 7: Config Sync

After all quality checks pass, invoke the **config-sync** agent to update agent knowledge files.

The config-sync agent will:
1. Detect all files changed during this implementation (`git diff --name-only HEAD`)
2. Map changed files to affected config areas (stores, domains, API, patterns)
3. Read current `.claude/skills/` and `.github/instructions/` files
4. Propose specific, minimal additions to any outdated sections
5. Wait for approval, then update **both** `.claude/skills/` and `.github/instructions/` pairs

If config-sync reports "no updates needed", proceed directly to Step 8.

---

## Step 8: Commit-Ready Report

```markdown
## Implementation Complete

### Summary
[Brief description of what was built]

### Files Changed
- `src/components/FeatureName.vue` — NEW: feature component
- `src/stores/featureStore.js` — NEW: Pinia store
- `src/__tests__/FeatureName.spec.js` — NEW: 8 unit tests

### Tests
- Unit: 8 added, 0 failing
- Lint: passed
- Build: passed

### Convention Compliance
- Applied naming rules ✓
- Used <script setup> Composition API ✓
- TDD: tests written before implementation ✓

### Next Steps
- [ ] Run E2E tests: `npm run test:e2e`
- [ ] Review in browser: `npm run dev`
```
