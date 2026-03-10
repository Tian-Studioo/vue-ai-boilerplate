---
name: vue-rules
description: Applies Vue 3 Composition API component design, script setup patterns, composables, props/emits, and Pinia store conventions. Use when implementing Vue components, composables, pages, or stores. Extends coding-standards skill with Vue-specific naming and structure rules.
---

# Vue 3 Development Rules

---

## Core Principle: Composition API Only

**`<script setup>` is mandatory.** Options API is forbidden in this project.

```vue
<!-- ✗ Bad — Options API -->
<script>
export default {
  data() { return { count: 0 } },
  methods: { increment() { this.count++ } }
}
</script>

<!-- ✓ Good — Composition API with script setup -->
<script setup>
import { ref } from 'vue'

const count = ref(0)
function increment() { count.value++ }
</script>
```

---

## Naming Conventions

### Component Files: PascalCase
- Filename: `UserCard.vue`, `AuthForm.vue`, `AppHeader.vue`
- Import and usage: `<UserCard />`, `<AuthForm />`
- Multi-word names to avoid conflicts with HTML elements (never `<Header />`, use `<AppHeader />`)

### Composables: use + PascalCase noun
```js
// ✓ Good
const { users, loadUsers } = useUserList()
const { isAuthenticated, login } = useAuthState()
const { theme, toggleTheme } = useThemeSettings()

// ✗ Bad
const userHelpers = useHelper()
const auth = authentication()
```

### Props: camelCase in JS, kebab-case in template
```vue
<script setup>
const props = defineProps({
  userName: String,       // camelCase in JS
  isActive: Boolean,
  itemCount: Number,
})
</script>

<!-- kebab-case in template -->
<UserCard user-name="John" :is-active="true" />
```

### Emits: verb+noun pattern, kebab-case
```js
const emit = defineEmits(['update:modelValue', 'confirm-delete', 'submit-form'])

// Event handler naming in parent: on + PascalCase
// <MyForm @submit-form="onSubmitForm" />
```

### Pinia Stores: use + PascalCase + Store
```js
// ✓ Good — store file: src/stores/userStore.js
export const useUserStore = defineStore('user', () => { /* ... */ })

// Usage
const userStore = useUserStore()
```

### Boolean Props: is/are/has/can/should prefix
```js
defineProps({
  isLoading: Boolean,
  isDisabled: Boolean,
  hasError: Boolean,
  canEdit: Boolean,
})
```

---

## Component Structure and Size

### Required Order in Single File Components

```vue
<script setup>
// 1. Imports
// 2. Props & Emits definition
// 3. Store references
// 4. Reactive state (ref, reactive)
// 5. Computed properties
// 6. Functions/Methods
// 7. Lifecycle hooks
// 8. Watchers (if needed)
</script>

<template>
  <!-- Single root element or Fragment -->
</template>

<style scoped>
/* Component-scoped styles */
</style>
```

### Component Size Limits

| Metric | Limit | Action if exceeded |
|--------|-------|--------------------|
| Lines in `<template>` | 150 | Split into sub-components |
| Lines in `<script setup>` | 200 | Extract to composable |
| Props count | 10 | Consider splitting component |
| Lines total (SFC) | 400 | Strong signal to decompose |

---

## Reactive State Patterns

### ref vs reactive

```js
// Use ref for primitives and single values
const count = ref(0)
const isLoading = ref(false)
const userName = ref('')

// Use reactive for related groups of state
const form = reactive({
  email: '',
  password: '',
  rememberMe: false,
})

// ✗ Avoid: reactive with primitives (cannot reassign entire object)
const state = reactive({ count: 0 }) // OK but prefer ref for atomic values
```

### No Side Effects in Reactive Computations

```js
// ✗ Bad — side effect in computed
const userDisplay = computed(() => {
  logAnalytics('viewed') // side effect!
  return `${user.value.firstName} ${user.value.lastName}`
})

// ✓ Good — pure computed
const userDisplay = computed(() =>
  `${user.value.firstName} ${user.value.lastName}`
)

// Log in a watcher or method instead
watch(userDisplay, () => logAnalytics('viewed'))
```

---

## Composables

### Single Responsibility
Each composable handles ONE concern.

```js
// ✓ Good — focused responsibility
// src/composables/useUserList.js
export function useUserList() {
  const users = ref([])
  const isLoading = ref(false)

  async function loadUsers() {
    isLoading.value = true
    try {
      users.value = await userService.getAll()
    } finally {
      isLoading.value = false
    }
  }

  return { users, isLoading, loadUsers }
}

// ✗ Bad — mixes user fetching + auth + routing
export function useUserAndAuthAndRouter() { /* ... */ }
```

### Composable Return Shape
Always return an object (object destructuring for multiple return values):

```js
export function useCounter() {
  const count = ref(0)
  function increment() { count.value++ }
  function decrement() { count.value-- }

  // ✓ Return object, not array
  return { count, increment, decrement }
}
```

### File Location
- `src/composables/use{FeatureName}.js`
- One composable per file
- Filename matches function name (camelCase): `useUserList.js`

---

## Props Design

### ≤7 Props Ideal, Object for 3+

```vue
// ✗ Bad — too many individual props
defineProps({ firstName, lastName, email, role, isActive, createdAt, updatedAt })

// ✓ Good — group related data
defineProps({
  user: {
    type: Object,
    required: true,
  },
  isActive: Boolean,
})
```

### Always Validate Props

```js
defineProps({
  userId: {
    type: Number,
    required: true,
  },
  variant: {
    type: String,
    default: 'default',
    validator: (value) => ['default', 'primary', 'danger'].includes(value),
  },
})
```

---

## Pinia Store Patterns

### Composition Store API (follows Vue Composition API style)

```js
// src/stores/userStore.js
import { ref, computed } from 'vue'
import { defineStore } from 'pinia'

export const useUserStore = defineStore('user', () => {
  // State (ref = state)
  const currentUser = ref(null)
  const users = ref([])

  // Getters (computed = getters)
  const isLoggedIn = computed(() => currentUser.value !== null)
  const activeUsers = computed(() => users.value.filter(u => u.isActive))

  // Actions (functions = actions)
  async function fetchUsers() {
    users.value = await userService.getAll()
  }

  function setCurrentUser(user) {
    currentUser.value = user
  }

  return { currentUser, users, isLoggedIn, activeUsers, fetchUsers, setCurrentUser }
})
```

---

## Vue Router Conventions

```js
// src/router/index.js
// Route names: camelCase
// Route paths: kebab-case

const routes = [
  {
    path: '/user-profile/:id',
    name: 'userProfile',                    // camelCase name
    component: () => import('@/pages/UserProfilePage.vue'),
  },
]
```

### Page Components
- Stored in `src/pages/`
- Named with `Page` suffix: `UserProfilePage.vue`, `DashboardPage.vue`
- Only import/compose components, handle routing-level concerns

---

## Template Guidelines

### Use Meaningful v-for Keys

```vue
<!-- ✗ Bad -->
<li v-for="(item, index) in items" :key="index">

<!-- ✓ Good -->
<li v-for="user in users" :key="user.id">
```

### Avoid v-if with v-for

```vue
<!-- ✗ Bad — v-if on same element as v-for -->
<li v-for="user in users" v-if="user.isActive" :key="user.id">

<!-- ✓ Good — filter before or wrap in template -->
<template v-for="user in activeUsers" :key="user.id">
  <li>{{ user.name }}</li>
</template>
```

### Encapsulate Complex Conditions

```vue
<!-- ✗ Bad — complex inline condition -->
<template>
  <div v-if="user && user.role === 'admin' && !isLoading && hasPermission">

<!-- ✓ Good — computed property -->
<script setup>
const canShowAdminPanel = computed(() =>
  user.value && user.value.role === 'admin' && !isLoading.value && hasPermission.value
)
</script>
<template>
  <div v-if="canShowAdminPanel">
```

---

## Error Handling

```js
// In composables and async functions
async function fetchUser(id) {
  isLoading.value = true
  error.value = null
  try {
    const data = await userService.getById(id)
    user.value = data
  } catch (err) {
    error.value = err.message
    console.error('fetchUser failed:', err)
    throw err  // Re-throw to allow caller to handle
  } finally {
    isLoading.value = false
  }
}
```

---

## File Structure Reference

```
src/
  components/         # Reusable UI components (PascalCase.vue)
    common/           # App-wide: AppButton.vue, AppModal.vue
    layout/           # Layout: AppHeader.vue, AppSidebar.vue
  composables/        # Composable functions (useFeatureName.js)
  pages/              # Router-level views (FeaturePage.vue)
  stores/             # Pinia stores (useFeatureStore.js)
  services/           # API calls and external services
    api/              # HTTP service modules
  router/             # Vue Router config
  assets/             # Static assets
  utils/              # Pure utility functions
```
