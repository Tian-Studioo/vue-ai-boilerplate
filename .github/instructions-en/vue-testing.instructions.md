---
applyTo: "**/*.spec.js"
---

# Vue Testing Standards

Apply these patterns to ALL test (`.spec.js`) files.

---

## File Location

```
src/
  __tests__/
    ComponentName.spec.js     # component tests
    useComposableName.spec.js # composable tests
    storeName.spec.js         # store tests
```

---

## AAA Pattern (Required)

Every test must follow Arrange → Act → Assert:

```js
it('displays error message when login fails', async () => {
  // Arrange
  const wrapper = mount(LoginForm)
  vi.mocked(authService.login).mockRejectedValue(new Error('Invalid credentials'))

  // Act
  await wrapper.find('[data-testid="submit-button"]').trigger('click')
  await flushPromises()

  // Assert
  expect(wrapper.find('[data-testid="error-message"]').text()).toBe('Invalid credentials')
})
```

---

## Component Test Template

```js
import { describe, it, expect, beforeEach, vi } from 'vitest'
import { mount } from '@vue/test-utils'
import { createTestingPinia } from '@pinia/testing'
import ComponentName from '@/components/ComponentName.vue'

describe('ComponentName', () => {
  let wrapper

  beforeEach(() => {
    wrapper = mount(ComponentName, {
      props: { /* default required props */ },
      global: {
        plugins: [createTestingPinia()]
      }
    })
  })

  it('renders correctly with default props', () => {
    expect(wrapper.find('[data-testid="component-root"]').exists()).toBe(true)
  })

  it('emits event when action is triggered', async () => {
    await wrapper.find('[data-testid="action-button"]').trigger('click')
    expect(wrapper.emitted('confirm')).toHaveLength(1)
  })
})
```

---

## Composable Test Template

```js
import { describe, it, expect, beforeEach } from 'vitest'
import { setActivePinia, createPinia } from 'pinia'
import { useFeatureComposable } from '@/composables/useFeatureComposable'

describe('useFeatureComposable', () => {
  beforeEach(() => {
    setActivePinia(createPinia())
  })

  it('returns initial state', () => {
    const { count, isLoading } = useFeatureComposable()
    expect(count.value).toBe(0)
    expect(isLoading.value).toBe(false)
  })
})
```

---

## Selectors

```js
// ✓ Use data-testid (stable, not affected by style changes)
wrapper.find('[data-testid="submit-button"]')
wrapper.find('[data-testid="user-list"]')

// ✗ Avoid CSS classes (change with styling)
wrapper.find('.btn-primary')
wrapper.find('.user-list')

// ✗ Avoid element types (too fragile)
wrapper.find('button')
wrapper.find('ul')
```

---

## Mocking

```js
// Mock modules
vi.mock('@/services/api/userService', () => ({
  fetchUser: vi.fn(),
  updateUser: vi.fn()
}))

// Mock implementation per test
vi.mocked(fetchUser).mockResolvedValue({ id: 1, name: 'Alice' })
vi.mocked(fetchUser).mockRejectedValue(new Error('Network error'))

// Clean up mocks — important!
afterEach(() => {
  vi.clearAllMocks()
})
```

---

## What to Test

| Category | Test |
|----------|------|
| Props | Verifiable rendering for each significant prop value |
| Emits | Each emit fires with correct payload |
| User interaction | Click, input, keyboard events |
| Loading states | Shows spinner when loading |
| Error states | Shows error message when error occurs |
| Empty states | Shows empty state when list is empty |
| Conditional rendering | v-if branches |

## What NOT to Test

- Internal implementation details (`$refs`, internal variables)
- CSS styles
- Third-party library behaviour
- Vue framework itself (don't test `v-model` binding syntax)
