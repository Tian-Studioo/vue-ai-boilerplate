---
applyTo: "**/*.vue"
---

# Vue Component Rules

Apply these patterns to ALL `.vue` files.

---

## Component Structure

Always use this SFC ordering:
```vue
<script setup>
// 1. Imports (external libs → internal → assets)
// 2. Props and emits definitions
// 3. Store injections
// 4. Reactive state (ref, reactive, computed)
// 5. Composable calls
// 6. Lifecycle hooks
// 7. Methods / handlers
</script>

<template>
  <!-- markup -->
</template>

<style scoped>
/* styles */
</style>
```

---

## script setup Rules

```vue
<!-- ✓ Always use script setup -->
<script setup>
const props = defineProps({ title: String })
const emit = defineEmits(['close'])
</script>

<!-- ✗ Never Options API -->
<script>
export default {
  data() { return {} }
}
</script>
```

---

## Props

```js
// ✓ Typed props with defaults
const props = defineProps({
  userId: {
    type: String,
    required: true
  },
  isDisabled: {
    type: Boolean,
    default: false
  }
})

// ✗ Untyped props
const props = defineProps(['userId', 'isDisabled'])
```

---

## Emits

```js
// ✓ Declared emits with kebab-case event names
const emit = defineEmits(['update:modelValue', 'confirm-delete', 'form-submit'])

// ✗ Undeclared or camelCase events
emit('updateModelValue', value)
emit('confirmDelete')
```

---

## Template Guidelines

```html
<!-- ✓ v-for with :key using stable unique id -->
<li v-for="item in items" :key="item.id">{{ item.name }}</li>

<!-- ✗ v-for without :key or using index as key (causes re-render bugs) -->
<li v-for="item in items">{{ item.name }}</li>
<li v-for="(item, index) in items" :key="index">{{ item.name }}</li>

<!-- ✓ v-if and v-for on different elements -->
<template v-if="hasItems">
  <li v-for="item in items" :key="item.id">{{ item.name }}</li>
</template>

<!-- ✗ v-if and v-for on same element -->
<li v-for="item in items" v-if="item.isActive" :key="item.id">...</li>
```

---

## Composables

```js
// ✓ Naming: use + PascalCase
export function useProductSearch() { ... }
export function useAuthState() { ... }

// ✓ Return reactive refs
export function useCounter() {
  const count = ref(0)
  function increment() { count.value++ }
  return { count, increment }
}

// ✗ Naming violations
export function productSearch() { ... }    // missing 'use'
export function UseProductSearch() { ... } // wrong case
```

---

## Pinia Store Pattern

```js
// ✓ Composition store (use in stores/[feature]Store.js)
export const useUserStore = defineStore('user', () => {
  // State = ref()
  const currentUser = ref(null)
  const isLoading = ref(false)

  // Getters = computed()
  const isAuthenticated = computed(() => currentUser.value !== null)

  // Actions = functions
  async function fetchCurrentUser() {
    isLoading.value = true
    try {
      currentUser.value = await api.get('/auth/me')
    } finally {
      isLoading.value = false
    }
  }

  return { currentUser, isLoading, isAuthenticated, fetchCurrentUser }
})

// ✗ Options store (not allowed in this project)
export const useUserStore = defineStore('user', {
  state: () => ({ ... }),
  actions: { ... }
})
```

---

## Component File Size Limits

| Type | Max recommended lines |
|------|-----------------------|
| Single-purpose component | 150 lines |
| Complex component with logic | 200 lines |
| Template section | 100 lines |
| Entire SFC | 400 lines |

If a component exceeds these limits, extract logic to composable or split into sub-components.

---

## CSS / SCSS Rules

### No Inline Styles in `<style>` Block
Never write CSS rules directly inside the `<style>` block. Create a dedicated `.scss` (or `.css`) file and import it.

```vue
<!-- ✓ -->
<style scoped>
@import './UserCard.scss';
</style>

<!-- ✗ -->
<style scoped>
.user-card {
  display: flex;
  padding: 16px;
}
</style>
```

Place the style file alongside the component:
```
components/UserCard/
  UserCard.vue
  UserCard.scss
```

### BEM Naming Convention
All CSS class names must follow Block__Element--Modifier (BEM) pattern.

```scss
// ✓ BEM
.user-card {}                    // Block
.user-card__avatar {}            // Element
.user-card__name {}              // Element
.user-card--featured {}          // Modifier
.user-card__avatar--large {}     // Element + Modifier

// ✗ Non-BEM
.userCard {}
.avatar {}
.card-name-text {}
.featured-card {}
```

### SCSS Max Nesting: 3 Levels
SCSS nesting must not exceed 3 levels deep.

```scss
// ✓ — 3 levels max
.user-card {                        // level 1
  &__body {                         // level 2
    &--highlighted {                // level 3
      color: red;
    }
  }
}

// ✗ — 4+ levels
.user-card {
  &__body {
    &--highlighted {
      span {                        // level 4 — too deep
        color: red;
      }
    }
  }
}
```

---

## data-testid Convention

Add `data-testid` to all interactive and key structural elements:

```html
<button data-testid="submit-button" @click="onSubmit">Submit</button>
<div data-testid="user-list">...</div>
<input data-testid="search-input" v-model="query" />
```

Format: `kebab-case`, descriptive, unique within the component.
