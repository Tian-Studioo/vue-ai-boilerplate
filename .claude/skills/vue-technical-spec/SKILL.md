---
name: vue-technical-spec
description: Defines the Vue AI Boilerplate technical environment, Vite config, project structure, build and quality check commands, Pinia store patterns, and Vue Router conventions. Use when configuring the project environment, setting up new features, or determining build/test commands.
---

# Technical Specification — Vue AI Boilerplate

---

## Tech Stack

| Role | Technology | Version |
|------|-----------|---------|
| UI Framework | Vue 3 | ^3.5 |
| State Management | Pinia | ^3.0 |
| Routing | Vue Router | ^5.0 |
| Build Tool | Vite | ^6.0 |
| Unit Testing | Vitest | latest |
| Component Testing | @vue/test-utils | ^2.4 |
| E2E Testing | Cypress | ^15 |
| Linting | Oxlint + ESLint | latest |
| Formatting | Prettier | latest |
| Language | JavaScript (ES Modules) | — |

---

## Project Structure

```
src/
  App.vue               # Root component
  main.js               # Entry point: createApp + plugins
  router/
    index.js            # Vue Router config
  stores/               # Pinia stores (use[Feature]Store.js)
  pages/                # Route-level components ([Feature]Page.vue)
  components/
    common/             # Shared UI components
    layout/             # Layout components (AppHeader, AppSidebar)
  composables/          # Shared composable functions (use[Feature].js)
  services/
    api/                # HTTP service modules
  assets/
    styles/             # Global CSS
    fonts/
    icons/
    images/
  utils/                # Pure utility functions
  directives/           # Custom Vue directives
  plugins/              # Vue plugin definitions
  middleware/           # Router middleware/guards
  config/               # App-level configuration
  modules/              # Feature modules (if using module pattern)
```

---

## Environment Variables

### Pattern: `import.meta.env` (Vite convention)

```js
// ✓ Correct — Vite environment variables
const apiUrl = import.meta.env.VITE_API_URL || 'http://localhost:3000'
const appName = import.meta.env.VITE_APP_NAME || 'Vue App'

// ✗ Wrong — process.env does NOT work in Vite browser builds
const apiUrl = process.env.API_URL
```

### Public variables (exposed to browser) must be prefixed `VITE_`

```env
# .env.example
VITE_API_URL=https://api.yourapp.com
VITE_APP_NAME=YOUR_PROJECT_NAME

# TODO [PROJECT]: Create .env.local from .env.example and fill real values
```

### Security: NEVER put secrets in Vite env vars

All frontend code is publicly visible in the browser. API keys, tokens, and secrets must be handled server-side.

```js
// ✗ Security risk — secret exposed in browser bundle
const apiKey = import.meta.env.VITE_SECRET_KEY

// ✓ Correct — backend proxy handles auth
const response = await fetch('/api/data')  // Backend adds auth header
```

---

## Entry Point Pattern

```js
// src/main.js
import { createApp } from 'vue'
import { createPinia } from 'pinia'
import App from './App.vue'
import router from './router'

const app = createApp(App)
app.use(createPinia())
app.use(router)
app.mount('#app')
```

---

## Vite Configuration

```js
// vite.config.js
import { defineConfig } from 'vite'
import vue from '@vitejs/plugin-vue'
import vueJsx from '@vitejs/plugin-vue-jsx'
import { fileURLToPath, URL } from 'node:url'

export default defineConfig({
  plugins: [vue(), vueJsx()],
  resolve: {
    alias: { '@': fileURLToPath(new URL('./src', import.meta.url)) },
  },
})
```

**Path alias**: Use `@/` to reference `src/`:
```js
import UserCard from '@/components/common/UserCard.vue'
import { useUserStore } from '@/stores/userStore'
```

---

## Build Commands

| Script | Command | Purpose |
|--------|---------|---------|
| `npm run dev` | `vite` | Start dev server (hot reload) |
| `npm run build` | `vite build` | Production build to `dist/` |
| `npm run preview` | `vite preview` | Preview production build locally |
| `npm run test:unit` | `vitest` | Run unit tests |
| `npm run test:e2e` | `start-server-and-test preview ... cypress run` | Run E2E against preview build |
| `npm run lint` | `run-s lint:*` | Run oxlint + eslint with auto-fix |
| `npm run format` | `prettier --write src/` | Format all src files |
| `npm run lang:en` | `node scripts/switch-lang.js en` | Switch AI config to English |
| `npm run lang:vn` | `node scripts/switch-lang.js vn` | Switch AI config to Vietnamese |

---

## Quality Check Phases

Run these phases in order before committing:

### Phase 1: Lint + Format
```bash
npm run lint      # oxlint + eslint auto-fix
npm run format    # prettier
```

### Phase 2: Unit Tests
```bash
npm run test:unit
```

### Phase 3: Build Validation
```bash
npm run build
```

### Phase 4: E2E Tests (when applicable)
```bash
npm run preview &
npm run test:e2e
```

**All phases must pass with zero errors before committing.**

---

## Code Style (from .prettierrc.json + .oxlintrc.json)

```json
// .prettierrc.json
{
  "semi": false,
  "singleQuote": true,
  "printWidth": 100
}
```

- No semicolons at end of statements
- Single quotes for strings
- 100 character line width
- 2 spaces indentation (`.editorconfig`)
- LF line endings

---

## Vue Router Configuration

```js
// src/router/index.js
import { createRouter, createWebHistory } from 'vue-router'

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    // TODO [PROJECT]: Add routes here
    // Pattern: { path: '/route-name', name: 'routeName', component: () => import('@/pages/FeaturePage.vue') }
  ],
})

export default router
```

### Route Naming Conventions
- **Path**: `/kebab-case/:paramName`
- **Name**: `camelCase` (e.g., `userProfile`, `orderHistory`)
- **Component**: Lazy-loaded with `() => import(...)` for code splitting

---

## Pinia Store Setup

```js
// src/stores/exampleStore.js
import { ref, computed } from 'vue'
import { defineStore } from 'pinia'

// Store ID: camelCase matching the store name
export const useCounterStore = defineStore('counter', () => {
  // State
  const count = ref(0)

  // Getters
  const doubleCount = computed(() => count.value * 2)

  // Actions
  function increment() {
    count.value++
  }

  return { count, doubleCount, increment }
})
```

---

## Path Alias Reference

| Alias | Resolves To | Example |
|-------|-------------|---------|
| `@/` | `./src/` | `import { useUserStore } from '@/stores/userStore'` |

---

## Non-functional Requirements

- **Browser support**: Chrome/Firefox/Safari/Edge (latest 2 major versions)
- **Performance**: Core Web Vitals compliant (LCP < 2.5s, FID < 100ms, CLS < 0.1)
- **Bundle size**: Monitor with `npm run build`; keep main chunk < 500KB
- **Accessibility**: WCAG 2.1 AA for interactive components
