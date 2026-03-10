## Description

<!-- What does this PR do? Describe the changes and why they were made. -->

## Type of change

- [ ] Bug fix
- [ ] New feature
- [ ] Refactor (no behaviour change)
- [ ] Docs / config update

## Related issue

Closes #<!-- issue number -->

## Convention Compliance Checklist

### Code quality
- [ ] All functions follow Single Responsibility Principle
- [ ] Functions have ≤2 parameters
- [ ] No magic numbers — named constants used
- [ ] No vague variable names (`data`, `temp`, `info`, `obj`)
- [ ] Boolean variables have `is`/`has`/`can` prefix
- [ ] `const` used over `let`; no `var`
- [ ] Strict equality `===` used throughout

### Vue specific
- [ ] `<script setup>` used — no Options API
- [ ] Composition API throughout
- [ ] `v-for` has `:key` with stable unique id
- [ ] `v-if` and `v-for` not on the same element
- [ ] Component names are PascalCase
- [ ] Composables named `use` + PascalCase
- [ ] No inline styles

### Testing
- [ ] Unit tests added/updated for changed behaviour
- [ ] Tests follow AAA pattern (Arrange / Act / Assert)
- [ ] `data-testid` attributes used for selectors

### Quality Gate
- [ ] `npm run lint` passes
- [ ] `npm run test:unit` passes
- [ ] `npm run build` passes

### Security
- [ ] No secrets or tokens in frontend code
- [ ] No `innerHTML` with unsanitized user data
- [ ] `import.meta.env.VITE_*` used for env vars (not `process.env`)

## Screenshots (if UI changes)

<!-- Add before/after screenshots for UI changes -->
