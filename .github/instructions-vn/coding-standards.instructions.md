---
applyTo: "**/*.{js,vue}"
---

# Tiêu chuẩn Coding

Áp dụng các tiêu chuẩn này cho TẤT CẢ file JavaScript và Vue.

---

## Mục 2: Quy tắc Đặt tên

### 2.1 — Biến và Hàm: camelCase
```js
// ✓
const userName = 'Alice'
function fetchUserProfile() {}

// ✗
const UserName = 'Alice'
function FetchUserProfile() {}
```

### 2.2 — Hằng số: SCREAMING_SNAKE_CASE
```js
// ✓
const MAX_RETRY_COUNT = 3
const API_TIMEOUT_MS = 5000

// ✗
const maxRetryCount = 3
const apiTimeoutMs = 5000
```

### 2.3 — Biến Boolean: Tiền tố is/has/can
```js
// ✓
const isLoading = ref(false)
const hasError = computed(() => !!error.value)
const canSubmit = computed(() => isValid.value && !isSubmitting.value)

// ✗
const loading = ref(false)
const error = computed(() => !!error.value)
const submitEnabled = computed(() => ...)
```

### 2.4 — Không Dùng Biến Một Chữ cái (trừ biến đếm vòng lặp)
```js
// ✓
const index = 0
for (let i = 0; i < items.length; i++) {}

// ✗
const x = getUserData()
const d = new Date()
```

### 2.5 — Không Có Tên Mơ hồ
```js
// ✗ Tên bị cấm
const data = fetchUser()     // data của cái gì?
const temp = calculate()     // tạm thời cái gì?
const info = getProduct()    // thông tin về cái gì?
const obj = createOrder()    // obj vô nghĩa

// ✓
const userData = fetchUser()
const discountedPrice = calculateDiscount()
const productInfo = getProduct()
const newOrder = createOrder()
```

### 2.6 — Không Có Magic Number
```js
// ✗
if (score > 80) { ... }
setTimeout(fn, 3000)

// ✓
const PASS_SCORE_THRESHOLD = 80
const AUTO_SAVE_DELAY_MS = 3000

if (score > PASS_SCORE_THRESHOLD) { ... }
setTimeout(fn, AUTO_SAVE_DELAY_MS)
```

---

## Mục 3: Quy tắc JavaScript

### 3.1 — const Thay cho let; Không Bao giờ var
```js
// ✓
const userId = 123
let count = 0
count += 1

// ✗
var userId = 123
```

### 3.2 — So sánh Chặt chẽ ===
```js
// ✓
if (value === null) { ... }
if (count === 0) { ... }

// ✗
if (value == null) { ... }
if (count == 0) { ... }
```

### 3.3 — Không Có else Không cần thiết Sau return
```js
// ✓ (early return)
function getLabel(status) {
  if (status === 'active') return 'Hoạt động'
  if (status === 'inactive') return 'Không hoạt động'
  return 'Không xác định'
}

// ✗
function getLabel(status) {
  if (status === 'active') {
    return 'Hoạt động'
  } else if (status === 'inactive') {
    return 'Không hoạt động'
  } else {
    return 'Không xác định'
  }
}
```

### 3.4 — Template Literal Thay vì Nối String
```js
// ✓
const message = `Xin chào, ${userName}! Bạn có ${count} thông báo.`

// ✗
const message = 'Xin chào, ' + userName + '! Bạn có ' + count + ' thông báo.'
```

### 3.5 — Destructuring
```js
// ✓
const { name, email } = user
const [first, ...rest] = items
function displayUser({ name, email }) { ... }

// ✗
const name = user.name
const email = user.email
```

---

## Mục 4: Quy tắc Hàm

### 4.1 — Chịu Trách nhiệm Đơn (QUAN TRỌNG NHẤT)
Mỗi hàm làm MỘT việc. Nếu bạn viết "và" trong mục đích hàm, cần tách nó ra.

```js
// ✓ — mỗi cái một trách nhiệm
async function fetchUserData(userId) {
  return await api.get(`/users/${userId}`)
}
function formatUserDisplayName(user) {
  return `${user.firstName} ${user.lastName}`
}

// ✗ — hai trách nhiệm
async function fetchAndFormatUser(userId) {
  const user = await api.get(`/users/${userId}`)
  return `${user.firstName} ${user.lastName}`
}
```

### 4.2 — Tối đa 2 Tham số
```js
// ✓ — 2 tham số
function createUser(name, email) { ... }

// ✓ — 3+ tham số → dùng options object
function createUser({ name, email, role = 'user', isActive = true }) { ... }

// ✗
function createUser(name, email, role, isActive, createdAt) { ... }
```

### 4.3 — Tên Hàm Dựa trên Động từ
```js
// ✓
function fetchProducts() {}
function validateEmail(email) {}
function calculateTotalPrice(items) {}
function formatCurrency(amount) {}

// ✗
function products() {}        // danh từ, không phải động từ
function emailCheck(email) {} // không phải động từ
function totalPrice(items) {} // không phải động từ
```

### 4.4 — Rule of Three (DRY)
Nếu cùng logic xuất hiện ở 3+ nơi, trích xuất thành utility hoặc composable dùng chung.

```js
// ✓ Sau khi thấy pattern 3 lần, trích xuất:
// src/utils/formatters.js
export function formatCurrency(amount, currency = 'VND') {
  return new Intl.NumberFormat('vi-VN', { style: 'currency', currency }).format(amount)
}
```
