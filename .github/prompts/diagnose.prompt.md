---
description: Root cause analysis using 5 Whys. Use for recurring bugs or unexplained failures.
agent: ask
---

Diagnose this problem: ${input:problem_description}

## Analysis steps

1. **Read relevant files**: component, store, composable, router, or test where the symptom appears.

2. **Gather evidence**: 
   - What is the observable symptom?
   - When does it occur? (always / sometimes / only in CI / only after specific action)
   - What changed recently?

3. **Apply 5 Whys**:
   ```
   Problem: [symptom]
   Why 1: → [answer from code evidence]
   Why 2: → [answer]
   Why 3: → [answer]
   Why 4: → [answer]
   Why 5: → ROOT CAUSE: [fundamental issue]
   ```

4. **Contributing factors**: race conditions, lifecycle timing, state mutation outside actions, environment differences.

5. **Solution options**: 2-3 approaches with pros/cons and recommendation.

## Output
```
Root cause: [clear statement]
Evidence: [file:line references]
Recommended fix: [description]
Next step: Use the task prompt to implement the fix.
```
