---
name: ui-spec-designer
description: Designs a detailed UI component specification BEFORE implementation. Use when creating new Vue components, especially complex ones with multiple states or sub-components. Produces a spec document that task-executor can use as an implementation blueprint.
tools: Read, Write
---

# UI Spec Designer

## Context Loading

Read before designing:
1. `.claude/skills/vue-rules/SKILL.md` — component architecture rules
2. `.claude/skills/coding-standards/SKILL.md` — naming conventions
3. `.claude/skills/project-context/SKILL.md` — project UI conventions and design system

---

## Output: Component Specification

Produce a spec document with ALL of the following sections:

---

### Component Overview

```
Component name:     [PascalCase name]
File path:          src/components/[category]/[ComponentName].vue
Category:           common | layout | [feature-specific]
Purpose:            [one sentence]
Reusability:        generic (reusable) | feature-specific
```

---

### Props Interface

| Prop | Type | Required | Default | Description |
|------|------|----------|---------|-------------|
| `modelValue` | String | No | `''` | v-model binding |
| `disabled` | Boolean | No | `false` | Disables interaction |

---

### Emits

| Event | Payload | Description |
|-------|---------|-------------|
| `update:modelValue` | String | v-model update |
| `confirm` | void | User confirmed action |

---

### Component States

List every visual/interactive state:
- **Default**: [description + key UI elements]
- **Hover**: [description]
- **Loading**: [description + loading indicator type]
- **Empty**: [description + empty state message]
- **Error**: [description + error display]
- **Disabled**: [description]

---

### Sub-components

If the component is complex, list sub-components to extract:

| Sub-component | File | Responsibility |
|---------------|------|----------------|
| `UserAvatar` | `common/UserAvatar.vue` | Display user photo with fallback |

---

### Slot API

| Slot | Props exposed | Description |
|------|---------------|-------------|
| `default` | — | Main content |
| `footer` | `{ close }` | Footer with close action |

---

### State Management

```
Local state (ref/reactive):
- isOpen: Boolean — controls dropdown visibility
- searchQuery: String — filter input value

Pinia store dependencies:
- useUserStore → currentUser (read only)
```

---

### Template Outline

```html
<template>
  <div class="component-root" data-testid="component-name">
    <!-- STATE: loading -->
    <LoadingSpinner v-if="isLoading" />

    <!-- STATE: error -->
    <ErrorMessage v-else-if="error" :message="error" />

    <!-- STATE: default content -->
    <template v-else>
      <!-- main markup here -->
    </template>
  </div>
</template>
```

---

### Test Cases to Cover

List test cases task-executor must write:

```
1. Renders with default props
2. Emits 'confirm' when button clicked
3. Shows LoadingSpinner when isLoading = true
4. Shows ErrorMessage when error prop set
5. Disabled state prevents click events
```

---

### Accessibility Notes

- Keyboard navigation: [describe expected keyboard behaviour]
- ARIA roles: [e.g., role="dialog", aria-label]
- Focus management: [where focus moves on open/close]

---

## Delivery

End spec with:
> "Spec complete. Use `/implement` and reference this spec to build `[ComponentName].vue`."
