---
name: vue-testing
description: Định nghĩa các pattern kiểm thử Vitest + Vue Test Utils unit, quy ước Cypress E2E, và yêu cầu coverage cho Vue 3 component. Dùng khi viết hoặc review test, thiết lập test infrastructure, hoặc quyết định cần test gì.
---

# Quy chuẩn kiểm thử Vue

---

## Stack kiểm thử

| Cấp độ | Công cụ | Vị trí |
|--------|---------|--------|
| Unit / Component | Vitest + @vue/test-utils | `src/__tests__/` hoặc `*.spec.js` cạnh source |
| E2E | Cypress | `cypress/e2e/` |

---

## Unit Test với Vitest + Vue Test Utils

### Vị trí và đặt tên file test

```
src/
  components/
    UserCard.vue
    UserCard.spec.js     # ← cạnh component
  composables/
    useUserList.js
    useUserList.spec.js
  stores/
    userStore.js
    userStore.spec.js
```

### Cấu trúc Component Test (AAA Pattern)

```js
import { describe, it, expect, vi } from 'vitest'
import { mount } from '@vue/test-utils'
import UserCard from './UserCard.vue'

describe('UserCard', () => {
  // Arrange: setup dùng chung cho describe block
  const defaultProps = {
    user: { id: 1, name: 'Nguyễn Văn An', isActive: true },
  }

  it('hiển thị tên người dùng', () => {
    // Arrange
    const wrapper = mount(UserCard, { props: defaultProps })

    // Assert
    expect(wrapper.text()).toContain('Nguyễn Văn An')
  })

  it('emit confirm-delete khi click nút xóa', async () => {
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

### Kiểm thử Composable

```js
import { describe, it, expect, vi, beforeEach } from 'vitest'
import { setActivePinia, createPinia } from 'pinia'
import { useUserList } from './useUserList'

vi.mock('@/services/api/userApi', () => ({
  getUsers: vi.fn(),
}))

import { getUsers } from '@/services/api/userApi'

describe('useUserList', () => {
  beforeEach(() => {
    setActivePinia(createPinia())
    vi.clearAllMocks()
  })

  it('tải danh sách users thành công', async () => {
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
})
```

---

## Cần test gì (Chỉ test behavior có thể quan sát)

| CẦN TEST | KHÔNG NÊN TEST |
|----------|----------------|
| Interface công khai của component (props → output) | Hàm private/internal |
| Events được emit | State nội bộ trực tiếp |
| Nội dung DOM được render | Chi tiết implementation |
| Giá trị trả về của composable | Nội tại reactivity |
| State, getters, actions của store | Behavior của Vue framework |
| Trạng thái lỗi và edge case | Behavior thư viện bên thứ ba |

---

## Hướng dẫn mock

### Luôn mock dependency bên ngoài

```js
// Mock API
vi.mock('@/services/api/userApi')

// Mock Vue Router
import { createRouter, createMemoryHistory } from 'vue-router'
const router = createRouter({ history: createMemoryHistory(), routes: [] })
const wrapper = mount(MyComponent, { global: { plugins: [router] } })
```

### Dùng data-testid cho selector ổn định

```vue
<!-- Trong template component -->
<button data-testid="submit-btn" @click="handleSubmit">Gửi</button>
<div data-testid="error-message" v-if="hasError">{{ errorMessage }}</div>
```

```js
// Trong test
wrapper.find('[data-testid="submit-btn"]').trigger('click')
expect(wrapper.find('[data-testid="error-message"]').text()).toBe('Lỗi rồi')
```

---

## Yêu cầu Coverage

Chạy: `npm run test:unit -- --coverage`

| Loại code | Coverage tối thiểu |
|-----------|-------------------|
| Components (common/) | 70% |
| Components (layout/) | 65% |
| Composables | 65% |
| Stores | 70% |
| Utils | 75% |
| Pages | 50% |
| Tổng thể | 60% |

---

## E2E với Cypress

### Pattern E2E Test

```js
// cypress/e2e/auth.cy.js
describe('Xác thực người dùng', () => {
  beforeEach(() => {
    cy.visit('/login')
  })

  it('đăng nhập thành công với thông tin hợp lệ', () => {
    cy.get('[data-testid="email-input"]').type('user@example.com')
    cy.get('[data-testid="password-input"]').type('password123')
    cy.get('[data-testid="login-btn"]').click()

    cy.url().should('include', '/dashboard')
  })
})
```

---

## Xử lý khi test thất bại

| Loại lỗi | Hành động |
|----------|-----------|
| Test có kỳ vọng sai (lỗi thời) | Sửa test |
| Implementation có bug | Sửa implementation |
| Test không ổn định (timing) | Thêm `await` / `waitFor` |
| Spec hợp lệ nhưng implementation khác | Xác nhận với người dùng trước khi thay đổi |

**Không bao giờ dùng skip/comment test để che lỗi.** Điều tra nguyên nhân trước.

---

## Quy trình TDD (Red-Green-Refactor)

1. **Red**: Viết test thất bại cho behavior muốn implement
2. **Green**: Viết code tối thiểu để test pass
3. **Refactor**: Cải thiện code trong khi giữ test xanh

**Bỏ qua TDD chỉ khi**:
- Thay đổi file config thuần túy
- Cập nhật tài liệu
- Hotfix khẩn cấp production (viết test ngay sau)
