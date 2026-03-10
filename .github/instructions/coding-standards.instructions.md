---
applyTo: "**/*.{js,vue}"
---

# Coding Standards — Standards Convention

Apply these standards to ALL JavaScript and Vue files.

---

## Section 2: Naming Rules

### 2.1 — Variables and Functions: camelCase
```js
// ✓
const userName = 'Alice'
function fetchUserProfile() {}

// ✗
const UserName = 'Alice'
function FetchUserProfile() {}
```

### 2.2 — Constants: SCREAMING_SNAKE_CASE
```js
// ✓
const MAX_RETRY_COUNT = 3
const API_TIMEOUT_MS = 5000

// ✗
const maxRetryCount = 3
const apiTimeoutMs = 5000
```

### 2.3 — Boolean Variables: is/has/can Prefix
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

### 2.4 — No Single-Letter Variables (except loop counters)
```js
// ✓
const index = 0
for (let i = 0; i < items.length; i++) {}

// ✗
const x = getUserData()
const d = new Date()
```

### 2.5 — No Vague Names
```js
// ✗ Forbidden names
const data = fetchUser()     // data of what?
const temp = calculate()     // temporary what?
const info = getProduct()    // info about what?
const obj = createOrder()    // obj is meaningless

// ✓
const userData = fetchUser()
const discountedPrice = calculateDiscount()
const productInfo = getProduct()
const newOrder = createOrder()
```

### 2.6 — No Magic Numbers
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

## Section 3: JavaScript Rules

### 3.1 — const Over let; Never var
```js
// ✓
const userId = 123
let count = 0
count += 1

// ✗
var userId = 123
```

### 3.2 — Strict Equality ===
```js
// ✓
if (value === null) { ... }
if (count === 0) { ... }

// ✗
if (value == null) { ... }
if (count == 0) { ... }
```

### 3.3 — No Unnecessary else After return
```js
// ✓ (early return)
function getLabel(status) {
  if (status === 'active') return 'Active'
  if (status === 'inactive') return 'Inactive'
  return 'Unknown'
}

// ✗
function getLabel(status) {
  if (status === 'active') {
    return 'Active'
  } else if (status === 'inactive') {
    return 'Inactive'
  } else {
    return 'Unknown'
  }
}
```

### 3.4 — Template Literals Over Concatenation
```js
// ✓
const message = `Hello, ${userName}! You have ${count} notifications.`

// ✗
const message = 'Hello, ' + userName + '! You have ' + count + ' notifications.'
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
function displayUser(user) { const name = user.name ... }
```

### 3.6 — Arrow Functions; No `function` Declarations
Always use arrow functions assigned to `const`. Never use `function` keyword declarations.

```js
// ✓
const fetchUser = async (userId) => {
  return await api.get(`/users/${userId}`)
}
const formatName = (user) => `${user.firstName} ${user.lastName}`

// ✗
function fetchUser(userId) { ... }
async function formatName(user) { ... }
```

> Exception: Vue composables exported as named functions are also acceptable
> (`export function useCounter() {}`) since they rely on hoisting semantics in some tooling.

---

## Section 4: Function Rules

### 4.1 — Single Responsibility (MOST IMPORTANT)
Each function does ONE thing. If you find yourself writing "and" in a function's purpose, it needs to be split.

```js
// ✓ — one responsibility each
async function fetchUserData(userId) {
  return await api.get(`/users/${userId}`)
}
function formatUserDisplayName(user) {
  return `${user.firstName} ${user.lastName}`
}

// ✗ — two responsibilities
async function fetchAndFormatUser(userId) {
  const user = await api.get(`/users/${userId}`)
  return `${user.firstName} ${user.lastName}`
}
```

### 4.2 — Maximum 2 Parameters
```js
// ✓ — 2 params
function createUser(name, email) { ... }

// ✓ — 3+ params → use options object
function createUser({ name, email, role = 'user', isActive = true }) { ... }

// ✗
function createUser(name, email, role, isActive, createdAt) { ... }
```

### 4.3 — Verb-Based Function Names
```js
// ✓
function fetchProducts() {}
function validateEmail(email) {}
function calculateTotalPrice(items) {}
function formatCurrency(amount) {}

// ✗
function products() {}       // noun, not verb
function emailCheck(email) {} // not a verb
function totalPrice(items) {} // not a verb
```

### 4.4 — Rule of Three (DRY)
If the same logic appears in 3+ places, extract it to a shared utility or composable.

```js
// ✓ After seeing the pattern 3 times, extract it:
// src/utils/formatters.js
export function formatCurrency(amount, currency = 'USD') {
  return new Intl.NumberFormat('en-US', { style: 'currency', currency }).format(amount)
}
```
