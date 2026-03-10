---
description: Review a Vue file or set of files against Standards conventions and project rules.
agent: ask
---

Review the following: ${input:file_or_description}

Load instruction files: coding-standards, vue-components, project-context.

Check for violations across these categories:

**BLOCKING** (must fix before merge):
- Naming violations: wrong case, magic numbers, vague names, missing boolean prefix
- Function violations: multiple responsibilities, 3+ params, noun-based names
- Vue violations: Options API usage, missing `:key` on `v-for`, `v-if`+`v-for` same element
- Security: secrets in code, `innerHTML` with unsanitized data, `process.env` usage

**WARNING** (should fix):
- Style inconsistencies, missing `data-testid`, unnecessary comments

**SUGGESTION** (nice to have):
- Extraction opportunities, readability improvements

Output format:
```
### BLOCKING
| Line | Rule | Issue | Fix |

### WARNING
| Line | Rule | Issue | Fix |

### SUGGESTION
| Line | Suggestion |

### Verdict: APPROVED | APPROVED_WITH_WARNINGS | BLOCKED
```
