---
description: Execute a single, bounded task with full convention compliance and TDD.
agent: agent
---

Execute this task: ${input:task_description}

## Workflow

1. Load coding-standards, vue-components, and vue-testing instruction files.
2. Read target file(s) to understand existing code.
3. Check for similar patterns: `grep -r "[pattern]" src/ -l`
4. **Red**: Write failing test that defines expected behaviour.
5. **Green**: Implement minimum code to pass the test.
6. **Refactor**: Remove duplication, improve readability.
7. Run: `npm run lint && npm run test:unit`

## Convention checklist
- [ ] camelCase variables, PascalCase components, use+PascalCase composables
- [ ] Functions ≤2 params, single responsibility, verb names, no side effects
- [ ] `<script setup>` only, Composition API
- [ ] `v-for` has `:key`, no `v-if`+`v-for` on same element
- [ ] `data-testid` on interactive elements

## Stop if 3+ files need changing → suggest `/implement` instead
