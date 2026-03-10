---
name: diagnose
description: Root cause analysis using 5 Whys method. Use when facing a recurring bug, unexpected behavior, test failures that don't make sense, or when the same issue keeps coming back. READ-ONLY analysis — no code changes.
---

# /diagnose — Root Cause Analysis

## Usage

```
/diagnose [description of the problem]
```

Examples:
- `/diagnose User store resets on page refresh`
- `/diagnose ProductList renders blank on first load but works after reload`
- `/diagnose test: "should display username" fails only in CI`

---

## Workflow

### 1. Gather Evidence

Read relevant files:
- The component or module where the symptom appears
- Related store(s)
- Related composable(s)
- Test file (if test is failing)
- router/index.js (if navigation-related)

Run diagnostics as needed:
```bash
# Check for environment differences
cat .env.local 2>/dev/null || echo "no .env.local"

# Check test configuration
cat vitest.config.js

# Check for multiple versions of same import
grep -r "from 'vue'" src/ --include="*.js" --include="*.vue" | head -20
```

### 2. Apply 5 Whys

Systematically ask "Why?" five times:

```
Problem: [describe the observable symptom]

Why 1: Why does [symptom] occur?
  → [answer based on code evidence]

Why 2: Why does [answer to Why 1]?
  → [answer]

Why 3: Why does [answer to Why 2]?
  → [answer]

Why 4: Why does [answer to Why 3]?
  → [answer]

Why 5: Why does [answer to Why 4]?
  → ROOT CAUSE: [the fundamental issue]
```

### 3. Contributing Factors

List any contributing factors (not root cause, but making it worse):
- Environment differences (dev vs CI)
- Race conditions (async timing)
- State mutation (Pinia store mutated outside action)
- Component lifecycle issues (`onMounted` timing)

### 4. Solution Options

Propose 2-3 solution options with trade-offs:

```
Option A: [name]
  Approach: [description]
  Pros: [benefits]
  Cons: [drawbacks]
  Recommended: yes/no

Option B: [name]
  ...
```

---

## Output

```
## Diagnosis Report: [problem]

### Root Cause
[clear statement of the root cause]

### Evidence
- [file:line] — [what it shows]

### 5 Whys Chain
Why 1 → Why 2 → Why 3 → Why 4 → ROOT CAUSE

### Recommended Fix
[Option name + one-paragraph description]

### Next Step
Use `/task Fix: [specific description]` to implement the fix.
```
