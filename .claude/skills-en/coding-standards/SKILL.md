---
name: coding-standards
description: Detects code smells, anti-patterns, and readability issues based on Standards JavaScript Coding Convention. Use when implementing features, reviewing code, or refactoring. Covers naming rules, JavaScript best practices, and function design principles.
---

# Coding Standards

> This skill is the authoritative source for coding standards in this project.

---

## Section 2: Naming Rules

### 2.1 Names Must Convey Purpose
Choose names that communicate intent to other developers at a glance.

```js
// ✗ Bad
const list1 = getUsers()
const list2 = getBlockedUsers()

// ✓ Good
const activeUsers = getUsers()
const listBlockedUsers = getBlockedUsers()
```

### 2.2 Consistency Throughout the Project
Pick one term and stick to it across the entire codebase.

```js
// ✗ Bad — mixing synonyms
function getPeople() {}
function fetchPersonById() {}

// ✓ Good — consistent
function getUsers() {}
function getUserById() {}
```

### 2.3 Use English for All Code
Code must be written in English. Four sentence-structure patterns map to code roles:

| Pattern | English Role | Code Type | Example |
|---------|-------------|-----------|---------|
| Declarative | Statement | variable | `userIsAuthenticated` |
| Imperative | Command | function | `authenticateUser` |
| Interrogative | Question | boolean function | `isUserAuthenticated()` |
| Exclamatory | Exclamation | constant | `AUTHENTICATION_ERROR` |

**Negative naming patterns**:
- Prefix un/non: `happy → unhappy`, `valid → invalid`
- Antonym: `success → failure`, `enable → disable`
- Prefix not/no/without: `payment → noPayment`, `access → noAccess`

### 2.4 Variables and Classes Are Nouns

```js
// ✓ Good
const firstName = 'John'
const lastName = 'Doe'
class UserProfile {}
```

### 2.5 Functions Start With a Verb

```js
// ✗ Bad
function userData() {}
function userList() {}

// ✓ Good
function getUser() {}
function makeDestination() {}
function calculateTotal() {}
```

**Common verb prefixes**:
- `get/fetch` — retrieve data
- `make` — factory method (returns new object)
- `is/are/has/can/should` — returns boolean
- `determine` — helper boolean (complex logic)
- `prepare` — formats/transforms data
- `push/apply/post/compute` — actions

**Consistency rule**: Use ONE verb per concept across whole project.
```js
// ✗ Bad
getArticles() / fetchUsers() / retrievePages()

// ✓ Good
getArticles() / getUsers() / getPages()
```

### 2.6 Names Must Be Readable (No Abbreviations)

```js
// ✗ Bad
const cAdd = '123 Main Street'
function onItmClk(ev) {}

// ✓ Good
const customerAddress = '123 Main Street'
function onItemClick(event) {}
```

### 2.7 No Magic Numbers — Always Name Constants

```js
// ✗ Bad
if (gender === 0) {}
else if (gender === 1) {}

// ✓ Good
const MALE = 0
const FEMALE = 1
if (gender === MALE) {}
```

### 2.8 camelCase for Variables

```js
// ✗ Bad
var firstname
var first_name
var first-name

// ✓ Good
const firstName = 'John'
```

Exceptions: class names → PascalCase, constants → UPPER_SNAKE_CASE, component names → PascalCase, private properties → _camelCase

### 2.9 Boolean Variables: is/are/has/can/should Prefix

```js
// ✗ Bad
const number = true
const equal = false
const encryption = true

// ✓ Good
const isNumber = true
const areEqual = false
const hasEncryption = true
```

### 2.10 PascalCase for Classes

```js
class Person {
  constructor(firstName, lastName) {
    this.firstName = firstName
    this.lastName = lastName
  }
}
```

### 2.11 UPPER_SNAKE_CASE for Constants

```js
const SECONDS = 60
const TOTAL_MONTHS_IN_A_YEAR = 12
const MAX_RETRY_ATTEMPTS = 3
```

### 2.12 No Redundant Context in Names

```js
// ✗ Bad — "Car" repeated inside Car object
const Car = { carMake: 'Honda', carModel: 'Accord', carColor: 'Blue' }

// ✓ Good
const Car = { make: 'Honda', model: 'Accord', color: 'Blue' }
```

### 2.13 No Negative Variable Names

```js
// ✗ Bad
const isNotHandsome = true
const doNotHelpPeople = false

// ✓ Good
const isHandsome = false
const helpPeople = true
```

---

## Section 3: JavaScript Rules

### 3.1 One Variable Per Line

```js
// ✗ Bad
let language = 'JavaScript', message = 'Hello', date = 'Monday'

// ✓ Good
let language = 'JavaScript'
let message = 'Hello'
let date = 'Monday'
```

### 3.2 const/let Only — Never var

```js
// ✗ Bad
var a = 1
var b = 2

// ✓ Good
const a = 1
const b = 2
let count = 1
if (true) { count += 1 }
```

Use `const` when reassignment isn't needed. Use `let` when it is. Never `var`.

### 3.3 Object Shorthand

```js
// ✗ Bad
const obj = { lukeSkywalker: lukeSkywalker }
const obj2 = { addValue: function(value) { return value } }

// ✓ Good
const obj = { lukeSkywalker }
const obj2 = { addValue(value) { return value } }
```

Group shorthand properties at the beginning of object declarations.

### 3.4 Array Naming and Operations

```js
// ✗ Bad — array name
const userList = []
const userArray = []

// ✓ Good — noun + s
const users = []

// Use spread to copy arrays
const itemsCopy = [...items]

// Use Array.from for array-like objects
const nodes = Array.from(document.querySelectorAll('div'))
```

### 3.5 Destructuring

```js
// Object destructuring for multiple properties
function getFullName({ firstName, lastName }) {
  return `${firstName} ${lastName}`
}

// Array destructuring
const [first, second] = arr

// Object destructuring for multiple return values (NOT array)
// ✗ Bad
function getCoords() { return [left, right, top, bottom] }

// ✓ Good
function getCoords() { return { left, right, top, bottom } }
```

### 3.6 Template Literals Over String Concatenation

```js
// ✗ Bad
'How are you, ' + name + '?'

// ✓ Good
`How are you, ${name}?`
```

### 3.7 Early Return — No Else After Return

```js
// ✗ Bad
function getStatus(x) {
  if (x > 0) {
    return 'positive'
  } else {
    return 'non-positive'
  }
}

// ✓ Good
function getStatus(x) {
  if (x > 0) return 'positive'
  return 'non-positive'
}
```

### 3.8 Multi-line Comments Use /** */

```js
// ✗ Bad
// line 1
// line 2

// ✓ Good
/**
 * line 1
 * line 2
 */
```

### 3.9 Curly Braces for Multi-line Blocks

```js
// ✗ Bad (multi-line context)
if (test)
  return false

// ✓ Good
if (test) {
  return false
}
```

### 3.10 Type Conversion

```js
// String conversion
String(value)                    // ✓
value + '' or value.toString()   // ✗

// Boolean conversion
Boolean(age) or !!age            // ✓
new Boolean(age)                 // ✗

// Number conversion
Number(inputValue)               // ✓
parseInt(inputValue, 10)         // ✓ (always specify radix)
+inputValue or inputValue >> 0   // ✗
```

### 3.11 Explanatory Variables for Complex Expressions

```js
// ✗ Bad
const city = address.match(cityZipCodeRegex)[1]
const zip  = address.match(cityZipCodeRegex)[2]

// ✓ Good
const [, city, zipCode] = address.match(cityZipCodeRegex) || []
```

### 3.12 Scientific Notation for Large Numbers

```js
// ✗ Bad
const SALARY = 150000000

// ✓ Good
const SALARY = 15e7
```

---

## Section 4: Function Rules

### 4.1 Functions Should Be Small
Small functions are easier to read, understand, fix, reuse, and test.

### 4.2 Descriptive Function Names

```js
// ✗ Bad — unclear what is being added
function addToDate(date, month) {}

// ✓ Good — explicit
function addMonthToDate(month, date) {}
```

### 4.3 Single Responsibility — MOST IMPORTANT RULE

A function should do ONE thing only. If a function does more than one thing, split it.

```js
// ✗ Bad — filtering AND emailing in one function
function emailClients(clients) {
  clients.forEach(client => {
    const record = db.lookup(client)
    if (record.isActive()) { email(client) }
  })
}

// ✓ Good — each function has one job
function emailActiveClients(clients) {
  clients.filter(isClientActive).forEach(email)
}
function isClientActive(client) {
  return db.lookup(client).isActive()
}
```

### 4.4 ≤2 Parameters — Object+Destructuring for 3+

```js
// ✗ Bad
function createMenu(title, body, buttonText, cancellable) {}

// ✓ Good
function createMenu({ title, body, buttonText, cancellable }) {}
createMenu({ title: 'Foo', body: 'Bar', buttonText: 'Baz', cancellable: true })
```

### 4.5 No Boolean Flag Parameters

Boolean flags signal a function is doing multiple things. Split into separate functions.

```js
// ✗ Bad
function setConfig(name, value) {
  if (name === 'theme') { /* ... */ }
  if (name === 'font') { /* ... */ }
}

// ✓ Good
function setTheme(value) {}
function setFont(value) {}
```

### 4.6 Default Parameters Over Condition Checks

```js
// ✗ Bad
function createBrand(name) {
  const brandName = name || 'Default Brand'
}

// ✓ Good
function createBrand(brandName = 'Default Brand') {}
```

### 4.7 DRY — No Duplicate Code

Consolidate similar code into a shared function. One change should only need to happen in one place.

### 4.8 Object.assign for Default Config

```js
// ✗ Bad
config.title = config.title || 'Foo'
config.body  = config.body  || 'Bar'

// ✓ Good
config = Object.assign({ title: 'Foo', body: 'Bar', cancellable: true }, config)
```

### 4.9 Avoid Side Effects

Functions should not mutate global variables, write to files, or produce effects outside their return value.

```js
// ✗ Bad — mutates external variable
let name = 'Ryan McDermott'
function splitIntoFirstAndLastName() {
  name = name.split(' ')
}

// ✓ Good — pure function
function splitIntoFirstAndLastName(name) {
  return name.split(' ')
}
```

### 4.10 Encapsulate Complex Conditions in Predicate Functions

```js
// ✗ Bad
if (fsm.state === 'fetching' && isEmpty(listNode)) { /* ... */ }

// ✓ Good
function shouldShowSpinner(fsm, listNode) {
  return fsm.state === 'fetching' && isEmpty(listNode)
}
if (shouldShowSpinner(fsmInstance, listNodeInstance)) { /* ... */ }
```

---

## Anti-patterns (Red Flags — Stop and Reconsider)

### Code Quality Anti-patterns
1. **Same code 3+ times** — violates Rule of Three; extract to shared function
2. **Multiple responsibilities in one file** — violates SRP
3. **Same content in multiple files** — violates DRY
4. **Changes without checking dependencies** — potential unexpected impact
5. **Code disabled with comments** — use version control instead
6. **Error suppression** — hiding problems creates technical debt

### Design Anti-patterns
- **"Make it work for now" thinking** — accumulates technical debt
- **Patchwork implementation** — unplanned additions break existing patterns
- **Symptomatic fixes** — surface-level fixes that don't solve root causes

---

## Debugging Techniques

### 1. Error Analysis
1. Read the full error message (first line)
2. Focus on first and last entries of the stack trace
3. Identify the first line where YOUR code appears

### 2. 5 Whys — Root Cause Analysis
```
Symptom: Build error
Why1: Type mismatch →
Why2: Interface was updated →
Why3: Dependency change →
Why4: Package update impact →
Why5: Major version upgrade with breaking changes
Root cause: Inappropriate version specification
```

### 3. Minimal Reproduction
Isolate problems by removing unrelated parts and replacing external dependencies with mocks.

---

## Rule of Three — Code Duplication Criteria

| Duplication Count | Action | Reason |
|-------------------|--------|--------|
| 1st time | Inline implementation | Cannot predict future changes |
| 2nd time | Consider future consolidation | Pattern beginning to emerge |
| 3rd time | Extract to shared function | Pattern established |

**Cases FOR extraction**: Business logic, complex algorithms, validation rules, bulk-change areas
**Cases AGAINST extraction**: Accidental matches, likely to diverge, simple test helpers
