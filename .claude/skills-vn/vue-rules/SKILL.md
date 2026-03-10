---
name: vue-rules
description: Áp dụng thiết kế component Vue 3 Composition API, pattern script setup, composables, props/emits, và quy ước Pinia store. Dùng khi implement Vue component, composable, page hoặc store. Mở rộng skill coding-standards với quy tắc đặt tên và cấu trúc đặc thù cho Vue.
---

# Quy tắc phát triển Vue 3

## Nguyên tắc cốt lõi: Chỉ dùng Composition API

**`<script setup>` là bắt buộc.** Options API bị cấm trong dự án này.

```vue
<!-- ✗ Sai — Options API -->
<script>
export default {
  data() { return { count: 0 } },
  methods: { increment() { this.count++ } }
}
</script>

<!-- ✓ Đúng — Composition API với script setup -->
<script setup>
import { ref } from 'vue'

const count = ref(0)
function increment() { count.value++ }
</script>
```

---

## Quy ước đặt tên

### File component: PascalCase
- Tên file: `UserCard.vue`, `AuthForm.vue`, `AppHeader.vue`
- Import và sử dụng: `<UserCard />`, `<AuthForm />`
- Tên nhiều từ để tránh trùng với HTML element (không dùng `<Header />`, dùng `<AppHeader />`)

### Composable: use + danh từ PascalCase
```js
// ✓ Đúng
const { users, loadUsers } = useUserList()
const { isAuthenticated, login } = useAuthState()
const { theme, toggleTheme } = useThemeSettings()

// ✗ Sai
const userHelpers = useHelper()
const auth = authentication()
```

### Props: camelCase trong JS, kebab-case trong template
```vue
<script setup>
const props = defineProps({
  userName: String,       // camelCase trong JS
  isActive: Boolean,
  itemCount: Number,
})
</script>

<!-- kebab-case trong template -->
<UserCard user-name="An" :is-active="true" />
```

### Emits: verb+noun pattern, kebab-case
```js
const emit = defineEmits(['update:modelValue', 'confirm-delete', 'submit-form'])

// Đặt tên event handler ở component cha: on + PascalCase
// <MyForm @submit-form="onSubmitForm" />
```

### Pinia Store: use + PascalCase + Store
```js
// ✓ Đúng — file: src/stores/userStore.js
export const useUserStore = defineStore('user', () => { /* ... */ })

// Sử dụng
const userStore = useUserStore()
```

### Props boolean: tiền tố is/are/has/can/should
```js
defineProps({
  isLoading: Boolean,
  isDisabled: Boolean,
  hasError: Boolean,
  canEdit: Boolean,
})
```

---

## Cấu trúc và kích thước component

### Thứ tự bắt buộc trong Single File Component

```vue
<script setup>
// 1. Imports
// 2. Định nghĩa Props & Emits
// 3. Store references
// 4. Reactive state (ref, reactive)
// 5. Computed properties
// 6. Hàm/Methods
// 7. Lifecycle hooks
// 8. Watchers (nếu cần)
</script>

<template>
  <!-- Single root element hoặc Fragment -->
</template>

<style scoped>
/* Style scoped cho component */
</style>
```

### Giới hạn kích thước component

| Chỉ số | Giới hạn | Hành động khi vượt |
|--------|----------|--------------------|
| Số dòng `<template>` | 150 | Tách thành sub-component |
| Số dòng `<script setup>` | 200 | Extract thành composable |
| Số props | 10 | Cân nhắc tách component |
| Tổng số dòng (SFC) | 400 | Tín hiệu mạnh cần phân tách |

---

## Pattern reactive state

### ref vs reactive

```js
// Dùng ref cho giá trị nguyên thủy và đơn lẻ
const count = ref(0)
const isLoading = ref(false)
const userName = ref('')

// Dùng reactive cho nhóm state liên quan
const form = reactive({
  email: '',
  password: '',
  rememberMe: false,
})
```

### Không có side effect trong computed

```js
// ✗ Sai — side effect trong computed
const userDisplay = computed(() => {
  logAnalytics('viewed') // side effect!
  return `${user.value.firstName} ${user.value.lastName}`
})

// ✓ Đúng — computed thuần
const userDisplay = computed(() =>
  `${user.value.firstName} ${user.value.lastName}`
)
```

---

## Composables

### Đơn trách nhiệm
Mỗi composable xử lý MỘT mối quan tâm.

```js
// ✓ Đúng — trách nhiệm tập trung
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
```

### Kiểu trả về của composable
Luôn trả về object (object destructuring cho nhiều giá trị trả về):

```js
export function useCounter() {
  const count = ref(0)
  function increment() { count.value++ }

  // ✓ Trả về object, không phải array
  return { count, increment }
}
```

### Vị trí file
- `src/composables/use{TenTinhNang}.js`
- Một composable một file
- Tên file khớp tên hàm (camelCase): `useUserList.js`

---

## Thiết kế Props

### ≤7 Props lý tưởng, dùng object cho 3+

```vue
// ✓ Đúng — nhóm dữ liệu liên quan
defineProps({
  user: {
    type: Object,
    required: true,
  },
  isActive: Boolean,
})
```

### Luôn validate Props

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

## Pattern Pinia Store

```js
// src/stores/userStore.js
import { ref, computed } from 'vue'
import { defineStore } from 'pinia'

export const useUserStore = defineStore('user', () => {
  // State
  const currentUser = ref(null)
  const users = ref([])

  // Getters (computed)
  const isLoggedIn = computed(() => currentUser.value !== null)
  const activeUsers = computed(() => users.value.filter(u => u.isActive))

  // Actions (functions)
  async function fetchUsers() {
    users.value = await userService.getAll()
  }

  return { currentUser, users, isLoggedIn, activeUsers, fetchUsers }
})
```

---

## Quy ước Vue Router

```js
// Route name: camelCase
// Route path: kebab-case
const routes = [
  {
    path: '/ho-so-nguoi-dung/:id',
    name: 'userProfile',
    component: () => import('@/pages/UserProfilePage.vue'),
  },
]
```

### Component Page
- Lưu ở `src/pages/`
- Tên có hậu tố `Page`: `UserProfilePage.vue`, `DashboardPage.vue`

---

## Hướng dẫn template

### Dùng key có ý nghĩa với v-for

```vue
<!-- ✗ Sai -->
<li v-for="(item, index) in items" :key="index">

<!-- ✓ Đúng -->
<li v-for="user in users" :key="user.id">
```

### Đóng gói điều kiện phức tạp

```vue
<!-- ✓ Đúng — dùng computed thay vì điều kiện phức tạp inline -->
<script setup>
const canShowAdminPanel = computed(() =>
  user.value?.role === 'admin' && !isLoading.value && hasPermission.value
)
</script>
<template>
  <div v-if="canShowAdminPanel">
```

---

## Cấu trúc thư mục tham khảo

```
src/
  components/         # Component UI tái sử dụng (PascalCase.vue)
    common/           # Toàn app: AppButton.vue, AppModal.vue
    layout/           # Layout: AppHeader.vue, AppSidebar.vue
  composables/        # Hàm composable (useFeatureName.js)
  pages/              # Màn hình cấp router (FeaturePage.vue)
  stores/             # Pinia stores (useFeatureStore.js)
  services/           # API calls và external services
    api/              # HTTP service modules
  router/             # Cấu hình Vue Router
  assets/             # Static assets
  utils/              # Hàm tiện ích thuần
```
