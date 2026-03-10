---
applyTo: "**/*.spec.js"
---

# Tiêu chuẩn Testing Vue

Áp dụng các pattern này cho TẤT CẢ file test (`.spec.js`).

---

## Vị trí File

```
src/
  __tests__/
    ComponentName.spec.js     # test component
    useComposableName.spec.js # test composable
    storeName.spec.js         # test store
```

---

## Pattern AAA (Bắt buộc)

Mỗi test phải theo Arrange → Act → Assert:

```js
it('hiển thị thông báo lỗi khi đăng nhập thất bại', async () => {
  // Arrange (Sắp xếp)
  const wrapper = mount(LoginForm)
  vi.mocked(authService.login).mockRejectedValue(new Error('Thông tin không hợp lệ'))

  // Act (Thực hiện)
  await wrapper.find('[data-testid="submit-button"]').trigger('click')
  await flushPromises()

  // Assert (Xác nhận)
  expect(wrapper.find('[data-testid="error-message"]').text()).toBe('Thông tin không hợp lệ')
})
```

---

## Template Test Component

```js
import { describe, it, expect, beforeEach, vi } from 'vitest'
import { mount } from '@vue/test-utils'
import { createTestingPinia } from '@pinia/testing'
import ComponentName from '@/components/ComponentName.vue'

describe('ComponentName', () => {
  let wrapper

  beforeEach(() => {
    wrapper = mount(ComponentName, {
      props: { /* props bắt buộc mặc định */ },
      global: {
        plugins: [createTestingPinia()]
      }
    })
  })

  it('render đúng với props mặc định', () => {
    expect(wrapper.find('[data-testid="component-root"]').exists()).toBe(true)
  })

  it('emit event khi action được kích hoạt', async () => {
    await wrapper.find('[data-testid="action-button"]').trigger('click')
    expect(wrapper.emitted('confirm')).toHaveLength(1)
  })
})
```

---

## Template Test Composable

```js
import { describe, it, expect, beforeEach } from 'vitest'
import { setActivePinia, createPinia } from 'pinia'
import { useFeatureComposable } from '@/composables/useFeatureComposable'

describe('useFeatureComposable', () => {
  beforeEach(() => {
    setActivePinia(createPinia())
  })

  it('trả về state khởi tạo', () => {
    const { count, isLoading } = useFeatureComposable()
    expect(count.value).toBe(0)
    expect(isLoading.value).toBe(false)
  })
})
```

---

## Selector

```js
// ✓ Dùng data-testid (ổn định, không bị ảnh hưởng bởi thay đổi style)
wrapper.find('[data-testid="submit-button"]')
wrapper.find('[data-testid="user-list"]')

// ✗ Tránh CSS class (thay đổi theo styling)
wrapper.find('.btn-primary')
wrapper.find('.user-list')

// ✗ Tránh kiểu phần tử (quá dễ vỡ)
wrapper.find('button')
wrapper.find('ul')
```

---

## Mocking

```js
// Mock module
vi.mock('@/services/api/userService', () => ({
  fetchUser: vi.fn(),
  updateUser: vi.fn()
}))

// Mock implementation theo từng test
vi.mocked(fetchUser).mockResolvedValue({ id: 1, name: 'Alice' })
vi.mocked(fetchUser).mockRejectedValue(new Error('Lỗi mạng'))

// Dọn dẹp mock — quan trọng!
afterEach(() => {
  vi.clearAllMocks()
})
```

---

## Những gì Cần Test

| Danh mục | Test |
|----------|------|
| Props | Render có thể xác nhận cho mỗi giá trị prop quan trọng |
| Emits | Mỗi emit được kích hoạt với payload đúng |
| Tương tác người dùng | Sự kiện click, input, bàn phím |
| Trạng thái loading | Hiển thị spinner khi loading |
| Trạng thái lỗi | Hiển thị thông báo lỗi khi có lỗi |
| Trạng thái rỗng | Hiển thị empty state khi danh sách trống |
| Render có điều kiện | Các nhánh v-if |

## Những gì KHÔNG Cần Test

- Implementation detail nội bộ (`$refs`, biến nội bộ)
- CSS style
- Hành vi của thư viện bên thứ ba
- Bản thân Vue framework (không test cú pháp binding `v-model`)
