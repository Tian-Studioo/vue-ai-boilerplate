---
name: sync-config
description: Manually trigger config synchronization. Analyzes recently changed files and proposes updates to .claude/skills/ and .github/instructions/ to keep agent knowledge in sync with the current project state. Use anytime — not just after /task or /implement.
---

# /sync-config — Manual Config Sync

## Usage

```
/sync-config
```

Run this anytime you want to check if agent config files are up to date with the current codebase.

Common scenarios:
- After making several manual edits outside of `/task` or `/implement`
- After merging a branch from another developer
- After a bulk refactor (renamed module, moved files)
- When a new team member notices config feels outdated

---

## Workflow

This command invokes the **config-sync agent**. It will:

1. Run `git diff --name-only HEAD` to detect changed files
2. Map changed files to config areas using the trigger map
3. Read current config files (both `.claude/skills/` and `.github/instructions/`)
4. Compare against what was implemented
5. Propose specific, minimal additions to outdated config sections
6. Wait for your approval
7. Apply approved changes to both `.claude/skills/` and `.github/instructions/` pairs

---

## What It Updates

| Changed files | Config updated |
|---|---|
| `src/stores/*.js` | `project-context` → Pinia Stores |
| `src/composables/*.js` | `project-context` → Composables |
| `src/pages/**` or `src/modules/**` | `project-context` → Main Domains |
| `src/services/**/*.js` | `project-context` → API Integration |
| `src/components/**/*.vue` | `vue-rules` (if new pattern) |
| `src/__tests__/*.spec.js` | `vue-testing` (if new pattern) |
| `.env*`, `vite.config.js` | `vue-technical-spec`, `CLAUDE.md` |
| `package.json` | `vue-technical-spec` → Tech Stack |

---

## Sync Target Pairs

Every update is applied to both files simultaneously:

| Claude Code | Copilot |
|---|---|
| `.claude/skills/project-context/SKILL.md` | `.github/instructions/project-context.instructions.md` |
| `.claude/skills/vue-rules/SKILL.md` | `.github/instructions/vue-components.instructions.md` |
| `.claude/skills/vue-testing/SKILL.md` | `.github/instructions/vue-testing.instructions.md` |
| `.claude/skills/coding-standards/SKILL.md` | `.github/instructions/coding-standards.instructions.md` |
| `.claude/skills/vue-technical-spec/SKILL.md` | `.github/copilot-instructions.md` (Tech Stack section) |

---

## Rules

- Config-sync only **adds or updates** — it never deletes existing entries
- All proposed changes require **explicit approval** before being written
- If no config-relevant files were changed, sync outputs "no updates needed" and stops
