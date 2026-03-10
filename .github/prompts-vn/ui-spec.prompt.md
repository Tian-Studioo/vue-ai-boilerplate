---
description: Thiết kế đặc tả component Vue hoàn chỉnh trước khi viết code.
agent: ask
---

Thiết kế spec cho: ${input:component_description}

Đọc file instruction vue-components và coding-standards trước khi thiết kế.

Tạo đặc tả hoàn chỉnh với:

## Tổng quan Component
- Tên (PascalCase), đường dẫn file (`src/components/[category]/[Tên].vue`), mục đích

## Props
Bảng: Prop | Kiểu | Bắt buộc | Mặc định | Mô tả

## Emits
Bảng: Sự kiện | Payload | Mô tả

## Các Trạng thái Component
Với mỗi trạng thái (mặc định, loading, lỗi, rỗng, disabled): người dùng thấy gì

## Sub-component cần tách (nếu phức tạp)

## State cục bộ (biến ref/reactive)

## Phụ thuộc Store (Pinia store cần thiết)

## Template skeleton
```html
<template>
  <div data-testid="component-name">
    <LoadingSpinner v-if="isLoading" />
    <ErrorMessage v-else-if="error" :message="error" />
    <template v-else>
      <!-- nội dung chính -->
    </template>
  </div>
</template>
```

## Test case (liệt kê những gì task executor phải test)

## Accessibility (bàn phím, ARIA, focus)

Kết thúc bằng: "Spec hoàn chỉnh. Yêu cầu tôi implement component này."
