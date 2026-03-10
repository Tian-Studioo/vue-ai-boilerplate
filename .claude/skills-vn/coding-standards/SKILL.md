---
name: coding-standards
description: Phát hiện code smell, anti-pattern và vấn đề đọc hiểu dựa trên Standards JavaScript Coding Convention. Dùng khi triển khai tính năng, review code, hoặc refactoring. Bao gồm quy tắc đặt tên, best practice JavaScript, và nguyên tắc thiết kế hàm.
---

# Quy chuẩn code

> Skill này là nguồn tham chiếu chính thức cho quy chuẩn code trong dự án này.  

---

## Phần 2: Quy tắc đặt tên (Naming Rules)

### 2.1 Tên phải thể hiện được mục đích
Chọn tên mà khi người khác đọc vào có thể hiểu được mục đích sử dụng ngay lập tức.

```js
// ✗ Sai
const list1 = getUsers()
const list2 = getBlockedUsers()

// ✓ Đúng
const activeUsers = getUsers()
const listBlockedUsers = getBlockedUsers()
```

### 2.2 Tính nhất quán xuyên suốt project
Chọn một thuật ngữ và dùng nhất quán trong toàn bộ codebase.

```js
// ✗ Sai — dùng lẫn lộn từ đồng nghĩa
function getPeople() {}
function fetchPersonById() {}

// ✓ Đúng — nhất quán
function getUsers() {}
function getUserById() {}
```

### 2.3 Sử dụng tiếng Anh trong code
Code phải viết bằng tiếng Anh. Bốn kiểu câu map tới các vai trò code:

| Kiểu câu | Vai trò tiếng Anh | Loại code | Ví dụ |
|----------|------------------|-----------|-------|
| Trần thuật | Statement | biến | `userIsAuthenticated` |
| Mệnh lệnh | Command | hàm | `authenticateUser` |
| Nghi vấn | Question | hàm trả boolean | `isUserAuthenticated()` |
| Cảm thán | Exclamation | hằng số | `AUTHENTICATION_ERROR` |

**Các pattern đặt tên phủ định**:
- Tiền tố un/non: `happy → unhappy`, `valid → invalid`
- Từ trái nghĩa: `success → failure`, `enable → disable`
- Tiền tố not/no/without: `payment → noPayment`, `access → noAccess`

### 2.4 Biến và class là danh từ

```js
// ✓ Đúng
const firstName = 'Nguyễn'
const lastName = 'Văn An'
class UserProfile {}
```

### 2.5 Hàm bắt đầu bằng động từ

```js
// ✗ Sai
function userData() {}
function userList() {}

// ✓ Đúng
function getUser() {}
function makeDestination() {}
function calculateTotal() {}
```

**Tiền tố động từ phổ biến**:
- `get/fetch` — lấy dữ liệu
- `make` — factory method (trả về object mới)
- `is/are/has/can/should` — trả về boolean
- `determine` — helper boolean (logic phức tạp)
- `prepare` — format/transform dữ liệu
- `push/apply/post/compute` — hành động

**Quy tắc nhất quán**: Dùng MỘT động từ cho mỗi khái niệm trong toàn project.
```js
// ✗ Sai
getArticles() / fetchUsers() / retrievePages()

// ✓ Đúng
getArticles() / getUsers() / getPages()
```

### 2.6 Tên phải dễ đọc (không viết tắt)

```js
// ✗ Sai
const cAdd = '123 Main Street'
function onItmClk(ev) {}

// ✓ Đúng
const customerAddress = '123 Main Street'
function onItemClick(event) {}
```

### 2.7 Không dùng magic number — luôn đặt tên hằng số

```js
// ✗ Sai
if (gender === 0) {}
else if (gender === 1) {}

// ✓ Đúng
const MALE = 0
const FEMALE = 1
if (gender === MALE) {}
```

### 2.8 camelCase cho biến

```js
// ✗ Sai
var firstname
var first_name

// ✓ Đúng
const firstName = 'An'
```

Ngoại lệ: class → PascalCase, hằng số → UPPER_SNAKE_CASE, component → PascalCase

### 2.9 Tiền tố is/are/has/can/should cho boolean

```js
// ✗ Sai
const number = true
const equal = false
const encryption = true

// ✓ Đúng
const isNumber = true
const areEqual = false
const hasEncryption = true
```

### 2.10 PascalCase cho class

```js
class NguoiDung {
  constructor(hoTen, email) {
    this.hoTen = hoTen
    this.email = email
  }
}
```

### 2.11 UPPER_SNAKE_CASE cho hằng số

```js
const SECONDS = 60
const TOTAL_MONTHS_IN_A_YEAR = 12
const MAX_RETRY_ATTEMPTS = 3
```

### 2.12 Không lặp ngữ cảnh thừa trong tên

```js
// ✗ Sai — "Car" lặp lại bên trong object Car
const Car = { carMake: 'Honda', carModel: 'Accord', carColor: 'Blue' }

// ✓ Đúng
const Car = { make: 'Honda', model: 'Accord', color: 'Blue' }
```

### 2.13 Không dùng tên biến phủ định

```js
// ✗ Sai
const isNotHandsome = true

// ✓ Đúng
const isHandsome = false
```

---

## Phần 3: Quy tắc JavaScript

### 3.1 Mỗi biến trên một dòng

```js
// ✗ Sai
let language = 'JavaScript', message = 'Hello', date = 'Monday'

// ✓ Đúng
let language = 'JavaScript'
let message = 'Hello'
let date = 'Monday'
```

### 3.2 Chỉ dùng const/let — không bao giờ dùng var

```js
// ✗ Sai
var a = 1

// ✓ Đúng
const a = 1     // khi không cần gán lại
let count = 1   // khi cần gán lại
```

### 3.3 Object shorthand

```js
// ✗ Sai
const obj = { lukeSkywalker: lukeSkywalker }
const obj2 = { addValue: function(value) { return value } }

// ✓ Đúng
const obj = { lukeSkywalker }
const obj2 = { addValue(value) { return value } }
```

### 3.4 Quy tắc mảng

```js
// ✗ Sai — tên mảng
const userList = []
const userArray = []

// ✓ Đúng — danh từ + s
const users = []

// Dùng spread để copy mảng
const itemsCopy = [...items]

// Dùng Array.from cho array-like objects
const nodes = Array.from(document.querySelectorAll('div'))
```

### 3.5 Destructuring

```js
// Object destructuring khi truy cập nhiều thuộc tính
function getFullName({ firstName, lastName }) {
  return `${firstName} ${lastName}`
}

// Array destructuring
const [first, second] = arr

// Trả về object thay vì array (dễ thêm/bỏ sau này)
function getCoords() { return { left, right, top, bottom } }
```

### 3.6 Template literal thay vì nối chuỗi

```js
// ✗ Sai
'Xin chào, ' + name + '!'

// ✓ Đúng
`Xin chào, ${name}!`
```

### 3.7 Early return — không cần else sau return

```js
// ✗ Sai
function getStatus(x) {
  if (x > 0) {
    return 'dương'
  } else {
    return 'không dương'
  }
}

// ✓ Đúng
function getStatus(x) {
  if (x > 0) return 'dương'
  return 'không dương'
}
```

### 3.8 Dùng /** */ cho comment nhiều dòng

```js
/**
 * Tính giá trị VAT cho đơn hàng
 * @param {number} price - giá gốc
 * @returns {number} giá sau VAT
 */
function calculateVAT(price) { return price * 1.1 }
```

### 3.9 Dấu ngoặc nhọn cho khối nhiều dòng

```js
// ✓ Đúng
if (test) {
  return false
}
```

### 3.10 Chuyển đổi kiểu dữ liệu

```js
String(value)          // ✓ chuyển sang String
Boolean(age) / !!age   // ✓ chuyển sang Boolean
Number(inputValue)     // ✓ chuyển sang Number
parseInt(inputValue, 10)  // ✓ luôn chỉ định radix 10
```

### 3.11 Biến giải thích cho biểu thức phức tạp

```js
// ✗ Sai
const city = address.match(cityZipCodeRegex)[1]

// ✓ Đúng
const [, city, zipCode] = address.match(cityZipCodeRegex) || []
```

### 3.12 Ký hiệu khoa học cho số lớn

```js
const SALARY = 15e7  // thay vì 150000000
```

---

## Phần 4: Quy tắc hàm (Function Rules)

### 4.1 Hàm càng nhỏ càng tốt
Hàm nhỏ dễ đọc, dễ hiểu, dễ sửa, dễ tái sử dụng và dễ test.

### 4.2 Tên hàm mô tả rõ chức năng

```js
// ✗ Sai — không rõ thêm gì vào
function addToDate(date, month) {}

// ✓ Đúng
function addMonthToDate(month, date) {}
```

### 4.3 Đơn trách nhiệm — QUY TẮC QUAN TRỌNG NHẤT

Một hàm chỉ làm MỘT việc. Khi hàm làm nhiều hơn 1 việc, hãy tách ra.

```js
// ✗ Sai — vừa lọc vừa gửi email
function emailClients(clients) {
  clients.forEach(client => {
    const record = db.lookup(client)
    if (record.isActive()) { email(client) }
  })
}

// ✓ Đúng — mỗi hàm một việc
function emailActiveClients(clients) {
  clients.filter(isClientActive).forEach(email)
}
function isClientActive(client) {
  return db.lookup(client).isActive()
}
```

### 4.4 ≤2 tham số — dùng object+destructuring cho 3+

```js
// ✗ Sai
function createMenu(title, body, buttonText, cancellable) {}

// ✓ Đúng
function createMenu({ title, body, buttonText, cancellable }) {}
createMenu({ title: 'Test', body: 'Nội dung', buttonText: 'OK', cancellable: true })
```

### 4.5 Không dùng boolean flag làm tham số

```js
// ✗ Sai
function setConfig(name, value) {
  if (name === 'theme') { /* ... */ }
  if (name === 'font') { /* ... */ }
}

// ✓ Đúng
function setTheme(value) {}
function setFont(value) {}
```

### 4.6 Dùng tham số mặc định

```js
// ✗ Sai
function createBrand(name) {
  const brandName = name || 'Thương hiệu mặc định'
}

// ✓ Đúng
function createBrand(brandName = 'Thương hiệu mặc định') {}
```

### 4.7 DRY — không code trùng lặp
Gom các đoạn code tương tự thành hàm dùng chung. Một thay đổi chỉ cần ở một nơi.

### 4.8 Object.assign cho config mặc định

```js
config = Object.assign({ title: 'Mặc định', cancellable: true }, config)
```

### 4.9 Tránh side effect

```js
// ✗ Sai — biến đổi biến ngoài
let name = 'Nguyễn Văn An'
function splitName() {
  name = name.split(' ')
}

// ✓ Đúng — hàm thuần
function splitName(name) {
  return name.split(' ')
}
```

### 4.10 Đóng gói điều kiện phức tạp vào hàm predicate

```js
// ✗ Sai
if (fsm.state === 'fetching' && isEmpty(listNode)) { /* ... */ }

// ✓ Đúng
function shouldShowSpinner(fsm, listNode) {
  return fsm.state === 'fetching' && isEmpty(listNode)
}
if (shouldShowSpinner(fsmInstance, listNodeInstance)) { /* ... */ }
```

---

## Anti-pattern (Dấu hiệu đỏ — Dừng và suy nghĩ lại)

### Code Quality Anti-pattern
1. **Cùng code 3+ lần** — vi phạm Rule of Three; extract thành hàm chung
2. **Nhiều trách nhiệm trong một file** — vi phạm SRP
3. **Cùng nội dung ở nhiều file** — vi phạm DRY
4. **Thay đổi mà không kiểm tra dependency** — có thể ảnh hưởng ngoài ý muốn
5. **Disable code bằng comment** — dùng version control thay thế

### Design Anti-pattern
- **"Làm cho chạy đã rồi tính"** — tích lũy technical debt
- **Sửa vá víu** — thêm tính năng không theo kế hoạch phá vỡ pattern hiện tại
- **Sửa triệu chứng thay vì nguyên nhân** — sửa bề mặt không giải quyết gốc rễ

---

## Kỹ thuật debug

### 1. Phân tích lỗi
1. Đọc toàn bộ thông báo lỗi (dòng đầu tiên)
2. Tập trung vào đầu và cuối stack trace
3. Tìm dòng FIRST trong code của bạn

### 2. 5 Tại sao — Phân tích nguyên nhân gốc rễ
```
Triệu chứng: Lỗi build
Tại sao 1: Type mismatch →
Tại sao 2: Interface bị cập nhật →
Tại sao 3: Thay đổi dependency →
Tại sao 4: Package update →
Tại sao 5: Major version upgrade có breaking changes
Nguyên nhân gốc: Chỉ định version không phù hợp
```

---

## Rule of Three — Tiêu chí code trùng lặp

| Số lần trùng | Hành động | Lý do |
|-------------|-----------|-------|
| Lần 1 | Implement inline | Chưa biết hướng phát triển |
| Lần 2 | Cân nhắc extract | Pattern bắt đầu hình thành |
| Lần 3 | Extract thành hàm chung | Pattern đã xác định |

**Nên extract**: Business logic, thuật toán phức tạp, validation rules  
**Không nên extract**: Kết quả trùng ngẫu nhiên, khả năng sẽ đi theo hướng khác
