---
description: Full feature implementation workflow. Loads all context, advises on approach, plans tasks, implements with TDD, and runs quality gate.
agent: agent
---

Implement the following feature: ${input:feature_description}

## Steps to follow

1. **Load context**: Read all instruction files (coding-standards, vue-components, vue-testing, project-context).

2. **Assess situation**: Check if similar patterns exist in `src/`. Find related files.

3. **Advise approach**: Identify the best pattern (component/composable/store/service). List applicable convention rules.

4. **Plan tasks**: Break implementation into small, testable tasks. List files to create/modify.

5. **Execute with TDD**:
   - Write failing tests first
   - Implement minimum code to pass
   - Refactor for clarity

6. **Quality gate**:
   ```bash
   npm run lint && npm run format && npm run test:unit && npm run build
   ```

7. **Report**: List files changed, tests added, quality results.

## Stop if
- 5+ files need changing (report and ask how to proceed)
- Same error twice — analyze root cause first
