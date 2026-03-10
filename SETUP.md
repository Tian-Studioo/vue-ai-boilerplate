# SETUP.md — Vue AI Boilerplate

This guide walks you through initializing a real project from this template.

---

## Quick Start

### Automated setup (recommended)

Run the interactive setup script **once** right after cloning:
```bash
npm run project:setup
```

or
```bash
bash scripts/setup.sh
```

The script will:
- Ask for your project name, description, API URL, team name, etc.
- Replace all `YOUR_*` placeholders in config and AI instruction files
- Create `.env.local` pre-filled with your values
- Install npm dependencies
- Reset git history and make a clean initial commit
- (Optional) Set your new git remote

After the script finishes, continue with **Step 2** below to fill in the remaining details that require longer descriptions (data models, business domain, roles, etc.).

---

### Manual setup (step by step)

#### Step 0 — Reset git history

```bash
rm -rf .git
git init
git add .
git commit -m "chore: initial project from vue-ai-boilerplate"

# Connect to your own repository
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
git push -u origin main
```

#### Step 1 — Rename and configure your project

Replace all `YOUR_*` placeholders. See the [Placeholder Reference](#placeholder-reference) below for every location.

The fastest way is to use the Claude Code wizard:
```bash
# In Claude Code (after project is set up):
/project-inject
```

Or do it manually by editing the files listed in [Placeholder Reference](#placeholder-reference).

#### Step 2 — Set up environment variables

```bash
cp .env.example .env.local
# Then edit .env.local with your real values
```

## AI Tool Configuration

This template ships with configs for 3 AI tools:

| Tool | Config Location |
|------|----------------|
| Claude Code | `.claude/` |
| GitHub Copilot | `.github/` |
| Cursor | `.cursorrules` |

## Placeholder Reference

> Replace ALL tokens below when starting a real project.

### `.claude/skills/project-context/SKILL.md`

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
| `project-inject.prompt.md` | **Setup wizard** — fill all YOUR_* placeholders |
| `implement.prompt.md` | Full feature workflow |
| `task.prompt.md` | Single task |
| `review.prompt.md` | Code review |
| `diagnose.prompt.md` | Bug diagnosis |
| `ui-spec.prompt.md` | Component spec design |
| `quality-fix.prompt.md` | Quality gate |

### How to use `project-inject.prompt.md`

1. Open GitHub Copilot Chat in VS Code (`Ctrl+Shift+I` / `Cmd+Shift+I`)
2. Click the **paperclip icon** → **Attach prompt file** → select `project-inject.prompt.md`
   _(or type `/project-inject` if the prompt is registered as a slash command)_
3. The agent will display a form — **fill in every field** and send it back
4. Review the summary table and confirm with **YES**
5. The agent replaces all `YOUR_*` tokens across all AI config files automatically
6. Verify with: `grep -r "YOUR_" .claude/skills .github/instructions CLAUDE.md`

---

## Checklist: New Project Setup

- [ ] Run `npm install`
- [ ] Fill all `YOUR_*` placeholders — choose one method:
  - **GitHub Copilot (VS Code)**: attach `project-inject.prompt.md` in Copilot Chat
  - **Claude Code**: run `/project-inject`
  - **Manual**: edit files listed in [Placeholder Reference](#placeholder-reference)
- [ ] Copy `.env.example` → `.env.local` and fill real values
- [ ] Test quality gate: `npm run lint && npm run test:unit && npm run build`
- [ ] Push to GitHub — CI will run automatically via `.github/workflows/ci.yml`

---

## AI Config File Count

| Location | Files |
|----------|-------|
| `.claude/` (skills, agents, commands) | 10 files |
| `.github/` (instructions, agents, prompts) | 9 files |
| Root | CLAUDE.md, .cursorrules |

**Total: ~21 files** — all generated from this template.
