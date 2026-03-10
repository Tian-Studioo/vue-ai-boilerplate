---
description: Review file Vue hoặc tập hợp file dựa trên quy ước Standards và quy tắc project.
agent: ask
---

Review phần sau: ${input:file_or_description}

Tải file instruction: coding-standards, vue-components, project-context.

Kiểm tra vi phạm theo các danh mục:

**CHẶN** (phải sửa trước khi merge):
- Vi phạm đặt tên: sai case, magic number, tên mơ hồ, thiếu tiền tố boolean
- Vi phạm hàm: nhiều trách nhiệm, 3+ tham số, tên danh từ
- Vi phạm Vue: dùng Options API, thiếu `:key` trong `v-for`, `v-if`+`v-for` cùng phần tử
- Bảo mật: secret trong code, `innerHTML` với dữ liệu chưa sanitize, dùng `process.env`

**CẢNH BÁO** (nên sửa):
- Không nhất quán style, thiếu `data-testid`, comment không cần thiết

**GỢI Ý** (tốt nếu có):
- Cơ hội trích xuất, cải thiện khả năng đọc

Định dạng output:
```
### CHẶN
| Dòng | Quy tắc | Vấn đề | Sửa |

### CẢNH BÁO
| Dòng | Quy tắc | Vấn đề | Sửa |

### GỢI Ý
| Dòng | Gợi ý |

### Kết luận: APPROVED | APPROVED_WITH_WARNINGS | BLOCKED
```
