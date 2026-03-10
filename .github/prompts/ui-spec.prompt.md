---
description: Design a complete Vue component specification before writing code.
agent: ask
---

Design a spec for: ${input:component_description}

Read vue-components and coding-standards instruction files before designing.

Produce a complete specification with:

## Component Overview
- Name (PascalCase), file path (`src/components/[category]/[Name].vue`), purpose

## Props
Table: Prop | Type | Required | Default | Description

## Emits
Table: Event | Payload | Description

## Component States
For each state (default, loading, error, empty, disabled): what the user sees

## Sub-components to extract (if complex)

## Local state (ref/reactive variables)

## Store dependencies (Pinia stores needed)

## Template skeleton
```html
<template>
  <div data-testid="component-name">
    <LoadingSpinner v-if="isLoading" />
    <ErrorMessage v-else-if="error" :message="error" />
    <template v-else>
      <!-- main content -->
    </template>
  </div>
</template>
```

## Test cases (list what task executor must test)

## Accessibility (keyboard, ARIA, focus)

End with: "Spec complete. Ask me to implement this component."
