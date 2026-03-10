# SETUP.md — Vue AI Boilerplate

This guide walks you through initializing a real project from this template.

---

## Quick Start (3 steps)

### Step 1 — Rename and configure your project

Replace all `YOUR_*` placeholders. See the [Placeholder Reference](#placeholder-reference) below for every location.

The fastest way is to use the Claude Code wizard:
```bash
# In Claude Code (after project is set up):
/project-inject
```

Or do it manually by editing the files listed in [Placeholder Reference](#placeholder-reference).

### Step 2 — Set up environment variables

```bash
cp .env.example .env.local
# Then edit .env.local with your real values
```

### Step 3 — Choose AI language

```bash
npm run lang:en   # English (default)
npm run lang:vn   # Vietnamese
npm run lang:status  # Check current language
```

---

## AI Tool Configuration

This template ships with configs for 3 AI tools:

| Tool | Config Location | Active Files |
|------|----------------|--------------|
| Claude Code | `.claude/` | Managed by `npm run lang:*` |
| GitHub Copilot | `.github/` | Managed by `npm run lang:*` |
| Cursor | `.cursorrules` | Single file (language-agnostic) |

### Language System

```
.claude/
  skills-en/        ← English skill files
  skills-vn/        ← Vietnamese skill files
  skills/           ← ACTIVE (copied by switch-lang.js)
  agents-en/
  agents-vn/
  agents/           ← ACTIVE
  commands-en/
  commands-vn/
  commands/         ← ACTIVE

.github/
  instructions-en/
  instructions-vn/
  instructions/     ← ACTIVE
  agents-en/
  agents-vn/
  agents/           ← ACTIVE
  prompts-en/
  prompts-vn/
  prompts/          ← ACTIVE
  copilot-instructions.en.md
  copilot-instructions.vn.md
  copilot-instructions.md   ← ACTIVE
```

Running `npm run lang:vn` copies all `*-vn/` dirs to their active counterparts.

---

## Placeholder Reference

> Replace ALL tokens below when starting a real project.

### `.claude/skills/project-context/SKILL.md`
_(also `.claude/skills-en/project-context/SKILL.md` and `.claude/skills-vn/project-context/SKILL.md`)_

| Token | Replace with |
|-------|-------------|
| `YOUR_PROJECT_NAME` | Your project's official name |
| `YOUR_PROJECT_DESCRIPTION` | One-sentence project description |
| `YOUR_PRIMARY_AUDIENCE` | Who uses this app |
| `YOUR_PROJECT_STATUS` | MVP / Production / Prototype |
| `YOUR_DOMAIN_1`, `YOUR_DOMAIN_2`, `YOUR_DOMAIN_3` | Main feature areas |
| `YOUR_API_BASE_URL` | Backend API base URL |
| `YOUR_AUTH_METHOD` | Bearer token / Cookie session / API key |
| `YOUR_DATABASE` | PostgreSQL / MongoDB / Supabase / etc. |
| `YOUR_STORE_1`, `YOUR_STORE_2` | Pinia store names |
| `YOUR_CONVENTION_1`, `YOUR_CONVENTION_2` | Project-specific rules |
| `YOUR_FIGMA_URL` | Figma design file URL |
| `YOUR_API_DOCS_URL` | API documentation URL |
| `YOUR_ISSUE_TRACKER_URL` | Jira / Linear / GitHub Projects URL |

### `.github/instructions/project-context.instructions.md`
_(also `instructions-en/` and `instructions-vn/`)_

Same tokens as the Claude skill above — must stay in sync.

### `.env.example`
```
VITE_API_URL=YOUR_API_URL       → Real API base URL
VITE_APP_NAME=YOUR_PROJECT_NAME → Your project name
```

---

## Directory Reference

| Directory | Purpose |
|-----------|---------|
| `src/pages/` | Route-level components (one per route) |
| `src/components/common/` | Shared, reusable UI components |
| `src/components/layout/` | Layout components (AppHeader, AppSidebar) |
| `src/composables/` | Shared composable functions (use*.js) |
| `src/stores/` | Pinia stores (*Store.js) |
| `src/services/api/` | HTTP service modules |
| `src/utils/` | Pure utility functions |
| `src/__tests__/` | All test files (*.spec.js) |

---

## Scripts Reference

| Script | Purpose |
|--------|---------|
| `npm run dev` | Start dev server |
| `npm run build` | Build for production |
| `npm run preview` | Preview production build |
| `npm run test:unit` | Run unit tests |
| `npm run test:e2e` | Run Cypress E2E tests |
| `npm run lint` | Lint + auto-fix |
| `npm run format` | Format with Prettier |
| `npm run lang:en` | Switch AI configs to English |
| `npm run lang:vn` | Switch AI configs to Vietnamese |
| `npm run lang:status` | Show current AI language |

---

## Claude Code Commands

Once Claude Code is set up, use these slash commands:

| Command | Purpose |
|---------|---------|
| `/implement` | Full feature implementation workflow |
| `/task` | Single bounded task |
| `/front-build` | Execute from existing plan |
| `/review` | Code review against conventions |
| `/diagnose` | Root cause analysis (5 Whys) |
| `/project-inject` | Fill project-context placeholders interactively |

---

## GitHub Copilot Prompts

In VS Code with GitHub Copilot, use these prompts (from `.github/prompts/`):

| Prompt | Purpose |
|--------|---------|
| `implement.prompt.md` | Full feature workflow |
| `task.prompt.md` | Single task |
| `review.prompt.md` | Code review |
| `diagnose.prompt.md` | Bug diagnosis |
| `ui-spec.prompt.md` | Component spec design |
| `quality-fix.prompt.md` | Quality gate |

---

## Checklist: New Project Setup

- [ ] Run `npm install`
- [ ] Copy `.env.example` → `.env.local` and fill values
- [ ] Replace all `YOUR_*` tokens (see [Placeholder Reference](#placeholder-reference))
- [ ] Set language: `npm run lang:en` or `npm run lang:vn`
- [ ] Test quality gate: `npm run lint && npm run test:unit && npm run build`
- [ ] Push to GitHub — CI will run automatically via `.github/workflows/ci.yml`
- [ ] (Optional) Run `/project-inject` in Claude Code to fill context interactively

---

## AI Config File Count

| Location | Files |
|----------|-------|
| `.claude/` (EN+VN skills, agents, commands) | 30 files |
| `.github/` (EN+VN instructions, agents, prompts) | 26 files |
| Root | CLAUDE.en.md, CLAUDE.vn.md, CLAUDE.md, .claudelang, .cursorrules |
| Scripts | scripts/switch-lang.js |

**Total: ~67 files** — all generated from this template.
