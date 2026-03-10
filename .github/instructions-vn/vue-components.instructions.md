---
applyTo: "**/*.vue"
---

# Quy tắc Component Vue

Áp dụng các pattern này cho TẤT CẢ file `.vue`.

---

## Cấu trúc Component

Luôn dùng thứ tự SFC này:
```vue
<script setup>
// 1. Import (lib bên ngoài → nội bộ → asset)
// 2. Định nghĩa props và emits
// 3. Inject store
// 4. Reactive state (ref, reactive, computed)
// 5. Gọi composable
// 6. Lifecycle hook
// 7. Method / handler
</script>

<template>
  <!-- markup -->
</template>

<style scoped>
/* styles */
</style>
```

---

## Quy tắc script setup

```vue
<!-- ✓ Luôn dùng script setup -->
<script setup>
const props = defineProps({ title: String })
const emit = defineEmits(['close'])
</script>

<!-- ✗ Không bao giờ dùng Options API -->
<script>
export default {
  data() { return {} }
}
</script>
```

---

## Props

```js
// ✓ Props có kiểu và giá trị mặc định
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

// ✗ Props không có kiểu
const props = defineProps(['userId', 'isDisabled'])
```

---

## Emits

```js
// ✓ Emit được khai báo với tên event kebab-case
const emit = defineEmits(['update:modelValue', 'confirm-delete', 'form-submit'])

// ✗ Emit không được khai báo hoặc dùng camelCase
emit('updateModelValue', value)
emit('confirmDelete')
```

---

## Hướng dẫn Template

```html
<!-- ✓ v-for với :key dùng id duy nhất, ổn định -->
<li v-for="item in items" :key="item.id">{{ item.name }}</li>

<!-- ✗ v-for không có :key hoặc dùng index làm key (gây bug re-render) -->
<li v-for="item in items">{{ item.name }}</li>
<li v-for="(item, index) in items" :key="index">{{ item.name }}</li>

<!-- ✓ v-if và v-for trên các phần tử khác nhau -->
<template v-if="hasItems">
  <li v-for="item in items" :key="item.id">{{ item.name }}</li>
</template>

<!-- ✗ v-if và v-for trên cùng phần tử -->
<li v-for="item in items" v-if="item.isActive" :key="item.id">...</li>
```

---

## Composable

```js
// ✓ Đặt tên: use + PascalCase
export function useProductSearch() { ... }
export function useAuthState() { ... }

// ✓ Trả về reactive refs
export function useCounter() {
  const count = ref(0)
  function increment() { count.value++ }
  return { count, increment }
}

// ✗ Vi phạm đặt tên
export function productSearch() { ... }    // thiếu 'use'
export function UseProductSearch() { ... } // sai case
```

---

## Pattern Pinia Store

```js
// ✓ Composition store (dùng trong stores/[feature]Store.js)
export const useUserStore = defineStore('user', () => {
  // State = ref()
  const currentUser = ref(null)
  const isLoading = ref(false)

  // Getter = computed()
  const isAuthenticated = computed(() => currentUser.value !== null)

  // Action = function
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

// ✗ Options store (không được phép trong project này)
export const useUserStore = defineStore('user', {
  state: () => ({ ... }),
  actions: { ... }
})
```

---

## Giới hạn Kích thước Component

| Loại | Dòng tối đa khuyến nghị |
|------|------------------------|
| Component đơn mục đích | 150 dòng |
| Component phức tạp có logic | 200 dòng |
| Phần template | 100 dòng |
| Toàn bộ SFC | 400 dòng |

Nếu component vượt quá giới hạn, trích xuất logic sang composable hoặc tách thành sub-component.

---

## Quy ước data-testid

Thêm `data-testid` vào tất cả phần tử tương tác và cấu trúc chính:

```html
<button data-testid="submit-button" @click="onSubmit">Gửi</button>
<div data-testid="user-list">...</div>
<input data-testid="search-input" v-model="query" />
```

Định dạng: `kebab-case`, mô tả rõ ràng, duy nhất trong component.
