# GitHub Copilot Instructions — Vue AI Boilerplate

This file defines standing rules for GitHub Copilot when working in this Vue 3 project.

---

## Tech Stack

- **Vue 3.5** with `<script setup>` (Composition API ONLY — Options API is forbidden)
- **Pinia ^3** for state management (composition store API)
- **Vue Router ^5** with lazy-loaded routes
- **Vite** with `@/` alias pointing to `src/`
- **JavaScript ES Modules** (NOT TypeScript)
- **Vitest** for unit tests, **Cypress** for E2E
- **Oxlint + ESLint + Prettier**: no semicolons, single quotes, 100 char width

---

## Mandatory Rules (Always Apply)

### Code Style
- No semicolons at end of statements
- Single quotes for strings (`'example'`, not `"example"`)
- 2-space indentation
- Template literals for string concatenation: `` `Hello ${name}` ``
- Arrow functions assigned to `const` — never `function` declarations

### CSS / SCSS
- All CSS class names must follow **BEM** (Block__Element--Modifier)
- SCSS nesting must not exceed **3 levels** deep
- Never write styles directly in `<style>` — create a `.scss` file alongside the component and `@import` it

### Naming
- Variables and functions: `camelCase`
- Components: `PascalCase`
- Composables: `use` + `PascalCase` (e.g., `useUserProfile`)
- Constants: `SCREAMING_SNAKE_CASE`
- Boolean variables: `is`/`has`/`can` prefix (e.g., `isLoading`, `hasError`)
- Event names: `kebab-case` (e.g., `confirm-delete`)

### Functions
- Each function does ONE thing only (Single Responsibility — most important rule)
- Maximum 2 parameters. Use object destructuring if more are needed
- Function names must be verbs that describe the action
- No side effects outside the function's stated purpose

### Vue Components
- Always use `<script setup>` — never Options API or class components
- Component file order: `<script setup>` → `<template>` → `<style scoped>`
- `v-for` must always have `:key` with a unique, stable identifier
- Never put `v-if` and `v-for` on the same element (use `<template>` wrapper)
- No inline styles — use scoped CSS classes

### Environment Variables
- Use `import.meta.env.VITE_*` (NOT `process.env`)
- Never put secrets or API keys in frontend code — they are visible in the browser

### State Management (Pinia)
- Use `defineStore` with composition API pattern
- `ref()` = state, `computed()` = getters, `function` = actions
- Mutable state lives in stores, not in global variables

---

## Anti-Patterns to Avoid

```js
// ✗ Options API
export default { data() { ... } }

// ✗ var declaration
var count = 0

// ✗ Loose equality
if (value == null)

// ✗ process.env in Vite
const url = process.env.API_URL

// ✗ Magic numbers
if (items.length > 25)

// ✗ Vague names
const data = fetchUser()
const temp = computeTotal()

// ✗ function declaration (use arrow function)
function myFunction() {}      // → const myFunction = () => {}

// ✗ Inline styles in <style> block
// <style scoped>.card { ... }</style>  → create CardName.scss and @import it

// ✗ Non-BEM class names
// .cardTitle, .featuredCard  → .card__title, .card--featured

// ✗ SCSS nesting deeper than 3 levels
// .a { .b { .c { .d { ... } } } }  → refactor or use BEM modifiers
```

---

## Testing Standards

- Test files: `src/__tests__/ComponentName.spec.js`
- Follow AAA pattern: Arrange → Act → Assert
- Use `data-testid` attributes for selectors (not CSS classes or element types)
- Test behaviour, not implementation details
- Mock external dependencies (`vi.fn()`, `vi.mock()`)

---

## Mandatory Workflow

Apply this 5-step workflow for any task that involves editing files.

### Step 1 — Context Load
- Invoke `@rule-advisor` to read relevant standards and project-context before touching any file
- This step is read-only — no edits occur here

### Step 2 — Advise
- `@rule-advisor` validates the planned approach against Vue rules and coding standards
- Output: confirmed approach or alternative recommendation

### Step 3 — Implement
- Follow TDD: write failing tests first → minimum implementation → refactor
- Execute approved edits; update progress every 3 file changes

### Step 4 — Quality Gate
```bash
npm run lint && npm run test:unit && npm run build
```
- Invoke `@quality-fixer` to run all checks and auto-fix issues
- All three phases must pass — do not skip on "minor" changes

### Step 5 — Config Sync
- Invoke `@config-sync` to detect changed files and propose knowledge updates
- Agent maps changes to affected `.claude/skills/` and `.github/instructions/` pairs
- Review and approve updates; skip only if config-sync reports "no updates needed"

---

## Instructions Index

Additional context-specific instructions:
- `.github/instructions/coding-standards.instructions.md` — full standards convention details
- `.github/instructions/vue-components.instructions.md` — Vue component patterns
- `.github/instructions/vue-testing.instructions.md` — testing patterns
- `.github/instructions/project-context.instructions.md` — project-specific rules (configure this)
