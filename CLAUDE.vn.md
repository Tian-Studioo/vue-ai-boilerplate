# Quy tắc phát triển Claude Code — Vue AI Boilerplate

> **Dự án**: YOUR_PROJECT_NAME
> **Mô tả**: YOUR_PROJECT_DESCRIPTION
> **URL**: YOUR_APP_URL
> **Team**: YOUR_TEAM_OR_ORG_NAME
>
> **TODO [PROJECT]**: Thay thế tất cả placeholder `YOUR_*` ở trên khi bắt đầu dự án thật.

---

## Nguyên tắc quan trọng nhất: Nghiên cứu OK, Triển khai DỪNG LẠI

**Phải có sự đồng ý của người dùng trước khi dùng bất kỳ công cụ Edit/Write/MultiEdit nào.**

- Trước khi chỉnh sửa: dùng công cụ đặt câu hỏi (AskUserQuestion / vscode_askQuestions) để trình bày thay đổi dự kiến và xin phép rõ ràng
- Nghiên cứu, đọc file, liệt kê thư mục và phân tích KHÔNG cần xin phép
- Ngoại lệ: nếu người dùng nói "cứ làm đi" hoặc "implement luôn", tiến hành trực tiếp

---

## Tiêu chuẩn chất lượng: Không bao giờ thỏa hiệp về kỹ thuật

- "Chạy được" vs "Triển khai đúng" → luôn chọn đúng
- Best practice tốn nhiều công → đề xuất trade-off cho người dùng trước
- Best practice lấy từ agent `rule-advisor` (Bước 1 trong quy trình bắt buộc)

---

## Quy trình thực thi bắt buộc

### Khởi tạo phiên làm việc
**Kích hoạt**: Trước khi phản hồi tin nhắn đầu tiên của người dùng trong phiên mới

- [ ] Chạy lệnh `date` để xác nhận ngày giờ hiện tại
- [ ] Thực thi skill `project-context` để hiểu điều kiện tiên quyết của dự án
- [ ] Kiểm tra `.claudelang` để xác nhận ngôn ngữ đang active

### Bước 1: Chuẩn bị nhiệm vụ
**Kích hoạt**: Khi bắt đầu bất kỳ công việc nào liên quan đến công cụ Edit/Write/MultiEdit

- [ ] Thực thi sub-agent `rule-advisor` (dùng công cụ Task)
- [ ] Cập nhật danh sách task với TaskCreate/TaskUpdate:
  - Ghi lại essence của task như tiêu chí hoàn thành
  - Phản ánh hướng dẫn hành động đầu tiên
  - Ghi lại các warning pattern như điểm kiểm tra trong quá trình thực thi

### Bước 2: Lập kế hoạch triển khai

- [ ] Điều tra phạm vi ảnh hưởng và xác định các file liên quan
- [ ] Trình bày phương án triển khai cho người dùng
- [ ] Dùng AskUserQuestion để xin phép rõ ràng trước khi chỉnh sửa

### Bước 3: Thực thi triển khai

- [ ] Thực thi Edit/Write/MultiEdit theo phương án đã được duyệt
- [ ] Cập nhật task với TaskUpdate sau mỗi 3 lần chỉnh sửa file

### Bước 4: Kiểm tra chất lượng

- [ ] Với task triển khai: thực thi sub-agent `quality-fixer` (dùng công cụ Task)
- [ ] Với task không triển khai: kiểm tra dựa theo các nguyên tắc từ `rule-advisor`
- [ ] Xác nhận không có lỗi và báo cáo hoàn thành

---

## Kích hoạt tự động dừng

Dừng lại và báo cáo trạng thái khi các điều kiện sau xảy ra:

| Điều kiện | Hành động |
|-----------|-----------|
| Phát hiện 5+ thay đổi file | Báo cáo phạm vi ảnh hưởng cho người dùng |
| Cùng một lỗi xảy ra 2 lần | Chạy lại rule-advisor, phân tích nguyên nhân gốc rễ |
| Dùng công cụ Edit 5 lần | Tạo báo cáo ảnh hưởng |
| Chỉnh sửa cùng 1 file 3 lần | Cân nhắc refactoring |

---

## Quy trình xử lý lỗi

1. Dừng lại
2. Chạy lại `rule-advisor`
3. Phân tích nguyên nhân gốc rễ (5 Tại sao)
4. Trình bày kế hoạch hành động cho người dùng
5. Thực hiện sửa lỗi sau khi được duyệt

---

## Yêu cầu xác nhận người dùng

Cần xác nhận rõ ràng từ người dùng trước khi triển khai trong các tình huống sau:

- Thay đổi kiến trúc (thêm layer mới, thay đổi trách nhiệm)
- Thêm dependency bên ngoài (npm packages, API ngoài)
- Breaking changes (API hiện tại, data structure, interface component)
- Nhiều phương án triển khai mà chưa rõ phương án nào tốt hơn

---

## Quản lý file làm việc

Tạo file làm việc tạm thời trong thư mục `./tmp/` (thư mục gốc project). Xóa sau khi hoàn thành.

---

## Tham chiếu Slash Commands

| Lệnh | Mục đích | Khi nào dùng |
|------|---------|--------------|
| `/implement` | Phát triển tính năng đầu-cuối | Tính năng mới, thay đổi phức tạp |
| `/task` | Nhiệm vụ đơn với độ chính xác theo skill | Bug fix, thay đổi nhỏ |
| `/front-build` | Thực thi từ work plan có sẵn | Tiếp tục triển khai |
| `/review` | Kiểm tra tuân thủ Vue + standards | Sau khi triển khai |
| `/diagnose` | Quy trình phân tích nguyên nhân gốc rễ | Debug, xử lý sự cố |
| `/project-inject` | Thiết lập skill project-context | Lần đầu dùng cho dự án mới |

---

## Tech Stack

- **Framework**: Vue 3.5 (Composition API, `<script setup>`)
- **State**: Pinia
- **Router**: Vue Router 5
- **Build**: Vite
- **Testing**: Vitest + @vue/test-utils (unit) / Cypress (E2E)
- **Lint**: Oxlint + ESLint + Prettier

## Các lệnh chính

```bash
npm run dev          # Khởi động dev server
npm run build        # Build production
npm run test:unit    # Chạy Vitest unit tests
npm run test:e2e     # Chạy Cypress E2E tests
npm run lint         # Chạy oxlint + eslint tự động sửa
npm run format       # Chạy prettier
npm run lang:en      # Chuyển AI config sang Tiếng Anh
npm run lang:vn      # Chuyển AI config sang Tiếng Việt
npm run lang:status  # Xem ngôn ngữ đang active
```

---

## Quy tắc code

- **Biến**: camelCase, danh từ, mô tả rõ (`activeUsers` không phải `list1`)
- **Hàm**: camelCase, động từ+danh từ (`getUser`, `makeDestination`)
- **Hằng số**: UPPER_SNAKE_CASE (`TOTAL_MONTHS_IN_A_YEAR`)
- **Class/Component**: PascalCase (`UserCard`, `AuthService`)
- **Boolean**: tiền tố `is/are/has/can/should` (`isActive`, `hasPermission`)
- **Không magic number**: luôn đặt tên hằng số
- **Không viết tắt**: `onItemClick` không phải `onItmClk`
- **Chỉ const/let**: không bao giờ dùng `var`
- **Đơn trách nhiệm**: hàm chỉ làm MỘT việc
- **≤2 tham số**: dùng object+destructuring cho 3+ tham số
- **Không side effect**: hàm trả về giá trị, không biến đổi global
- **DRY**: không code trùng lặp
