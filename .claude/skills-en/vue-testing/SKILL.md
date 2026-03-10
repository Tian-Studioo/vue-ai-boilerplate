---
name: vue-testing
description: Defines Vitest + Vue Test Utils unit testing patterns, Cypress E2E conventions, and coverage requirements for Vue 3 components. Use when writing or reviewing tests, setting up test infrastructure, or deciding what to test.
---

# Vue Testing Standards

---

## Testing Stack

| Layer | Tool | Location |
|-------|------|----------|
| Unit / Component | Vitest + @vue/test-utils | `src/__tests__/` or `*.spec.js` alongside source |
| E2E | Cypress | `cypress/e2e/` |

---

## Unit Testing with Vitest + Vue Test Utils

### Test File Location and Naming

```
src/
  components/
    UserCard.vue
    UserCard.spec.js     # ← alongside component
  composables/
    useUserList.js
    useUserList.spec.js
  stores/
    userStore.js
    userStore.spec.js
  __tests__/
    App.spec.js          # ← or in dedicated __tests__ dir
```

### Component Test Structure (AAA Pattern)

```js
import { describe, it, expect, vi } from 'vitest'
import { mount } from '@vue/test-utils'
import UserCard from './UserCard.vue'

describe('UserCard', () => {
  // Arrange: shared setup per describe block
  const defaultProps = {
    user: { id: 1, name: 'John Doe', isActive: true },
  }

  it('displays user name', () => {
    // Arrange
    const wrapper = mount(UserCard, { props: defaultProps })

    // Act (implicit in this case)

    // Assert
    expect(wrapper.text()).toContain('John Doe')
  })

  it('emits confirm-delete when delete button clicked', async () => {
    // Arrange
    const wrapper = mount(UserCard, { props: defaultProps })

    // Act
    await wrapper.find('[data-testid="delete-btn"]').trigger('click')

    // Assert
    expect(wrapper.emitted('confirm-delete')).toBeTruthy()
    expect(wrapper.emitted('confirm-delete')[0]).toEqual([1])
  })
})
```

### Composable Testing

```js
import { describe, it, expect, vi, beforeEach } from 'vitest'
import { setActivePinia, createPinia } from 'pinia'
import { useUserList } from './useUserList'

// Mock service layer
vi.mock('@/services/api/userApi', () => ({
  getUsers: vi.fn(),
}))

import { getUsers } from '@/services/api/userApi'

describe('useUserList', () => {
  beforeEach(() => {
    setActivePinia(createPinia())
    vi.clearAllMocks()
  })

  it('loads users on mount', async () => {
    // Arrange
    const mockUsers = [{ id: 1, name: 'Alice' }]
    getUsers.mockResolvedValue(mockUsers)

    // Act
    const { users, isLoading, loadUsers } = useUserList()
    await loadUsers()

    // Assert
    expect(users.value).toEqual(mockUsers)
    expect(isLoading.value).toBe(false)
  })

  it('sets isLoading during fetch', async () => {
    let resolvePromise
    getUsers.mockReturnValue(new Promise(resolve => { resolvePromise = resolve }))

    const { users, isLoading, loadUsers } = useUserList()
    const fetchPromise = loadUsers()

    expect(isLoading.value).toBe(true)

    resolvePromise([])
    await fetchPromise
    expect(isLoading.value).toBe(false)
  })
})
```

### Pinia Store Testing

```js
import { describe, it, expect, beforeEach } from 'vitest'
import { setActivePinia, createPinia } from 'pinia'
import { useUserStore } from './userStore'

describe('useUserStore', () => {
  beforeEach(() => {
    setActivePinia(createPinia())
  })

  it('increments count', () => {
    const store = useUserStore()
    expect(store.count).toBe(0)
    store.increment()
    expect(store.count).toBe(1)
  })
})
```

---

## What to Test (Observable Behavior Only)

| MUST TEST | MUST NOT TEST |
|-----------|---------------|
| Public component interface (props → rendered output) | Private/internal helper functions |
| Emitted events | Component internal state directly |
| Rendered DOM content | Implementation details (which ref was used) |
| Composable return values | Reactivity internals |
| Store state, getters, actions | Vue framework behavior |
| Error states and edge cases | Third-party library behavior |

---

## Mocking Guidelines

### Always Mock External Dependencies

```js
// Mock API calls
vi.mock('@/services/api/userApi')

// Mock Vue Router
import { createRouter, createMemoryHistory } from 'vue-router'
const router = createRouter({ history: createMemoryHistory(), routes: [] })
const wrapper = mount(MyComponent, { global: { plugins: [router] } })

// Mock Pinia store
const store = useUserStore()
store.isLoading = true  // Direct state mutation in tests is fine
```

### Use data-testid for Stable Selectors

```vue
<!-- In component template -->
<button data-testid="submit-btn" @click="handleSubmit">Submit</button>
<div data-testid="error-message" v-if="hasError">{{ errorMessage }}</div>
```

```js
// In tests
wrapper.find('[data-testid="submit-btn"]').trigger('click')
expect(wrapper.find('[data-testid="error-message"]').text()).toBe('Error msg')
```

---

## Coverage Requirements

Run with: `npm run test:unit -- --coverage`

| Code Type | Minimum Coverage |
|-----------|-----------------|
| Components (common/) | 70% |
| Components (layout/) | 65% |
| Composables | 65% |
| Stores | 70% |
| Utils | 75% |
| Pages | 50% |
| Overall | 60% |

---

## E2E Testing with Cypress

### File Location and Naming

```
cypress/
  e2e/
    auth.cy.js        # feature-based naming
    user-profile.cy.js
  fixtures/
    user.json         # test data
  support/
    commands.js       # custom commands
```

### E2E Test Pattern

```js
// cypress/e2e/auth.cy.js
describe('Authentication', () => {
  beforeEach(() => {
    cy.visit('/login')
  })

  it('logs in with valid credentials', () => {
    cy.get('[data-testid="email-input"]').type('user@example.com')
    cy.get('[data-testid="password-input"]').type('password123')
    cy.get('[data-testid="login-btn"]').click()

    cy.url().should('include', '/dashboard')
    cy.get('[data-testid="user-greeting"]').should('contain', 'Welcome')
  })

  it('shows error with invalid credentials', () => {
    cy.get('[data-testid="email-input"]').type('wrong@example.com')
    cy.get('[data-testid="password-input"]').type('wrongpass')
    cy.get('[data-testid="login-btn"]').click()

    cy.get('[data-testid="error-message"]').should('be.visible')
  })
})
```

### Custom Cypress Commands

```js
// cypress/support/commands.js
Cypress.Commands.add('login', (email = 'test@example.com', password = 'password') => {
  cy.visit('/login')
  cy.get('[data-testid="email-input"]').type(email)
  cy.get('[data-testid="password-input"]').type(password)
  cy.get('[data-testid="login-btn"]').click()
  cy.url().should('not.include', '/login')
})
```

---

## Test Failure Response

| Failure Type | Action |
|-------------|--------|
| Test has wrong expectation (outdated) | Fix the test |
| Implementation has a bug | Fix the implementation |
| Flaky test (timing) | Add `await` / `waitFor` / `cy.wait` appropriately |
| Valid spec but implementation different | Confirm with user before changing |

**Never use `vi.mock` or skip tests to suppress failures.** Investigate root cause first.

---

## TDD Workflow (Red-Green-Refactor)

1. **Red**: Write a failing test for the behavior you want
2. **Green**: Write minimal code to make the test pass
3. **Refactor**: Improve code quality while keeping tests green

**Skip TDD only for**:
- Pure config file changes
- Documentation-only updates
- Emergency production hotfixes (write tests immediately after)
