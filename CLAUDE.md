# Claude Code Development Rules — Vue AI Boilerplate

> **Project**: YOUR_PROJECT_NAME  
> **Description**: YOUR_PROJECT_DESCRIPTION  
> **URL**: YOUR_APP_URL  
> **Team**: YOUR_TEAM_OR_ORG_NAME  
>
> **TODO [PROJECT]**: Replace all `YOUR_*` placeholders above when starting a real project.

---

## Most Important Principle: Research OK, Implementation STOP

**User approval is mandatory before using any Edit/Write/MultiEdit tools.**

- Before editing: use available question tools (AskUserQuestion / vscode_askQuestions) to present the planned changes and obtain explicit approval
- Research, reading, file listing, and analysis do NOT require approval
- Exception: if user says "just do it" or "implement now", proceed directly

---

## Quality Standard: Never Compromise Technically

- "Just works" vs "Correct implementation" → always choose correct
- Best practice requires significant cost → propose trade-offs to user first
- Best practices come from the `rule-advisor` agent (Step 1 of mandatory process)

---

## Mandatory Execution Process

### Session Initialization
**Trigger**: Before responding to the first user message in a new session

- [ ] Run `date` command to confirm current date/time
- [ ] Execute `project-context` skill to understand project prerequisites

### Step 1: Task Preparation
**Trigger**: When starting any work involving Edit/Write/MultiEdit tools

- [ ] Execute `rule-advisor` sub-agent (using Task tool)
- [ ] Update task list with TaskCreate/TaskUpdate:
  - Record task essence as completion criteria
  - Reflect first action guidance as first action
  - Record warning patterns as checkpoints during execution

### Step 2: Implementation Planning

- [ ] Investigate impact scope and identify related files
- [ ] Present implementation approach to user
- [ ] Use AskUserQuestion to obtain explicit approval before editing

### Step 3: Implementation Execution

- [ ] Execute Edit/Write/MultiEdit following the approved approach
- [ ] Update tasks with TaskUpdate every 3 file edits (confirm progress and direction)

### Step 4: Quality Verification

- [ ] For implementation tasks: execute `quality-fixer` sub-agent (using Task tool)
- [ ] For non-implementation tasks: verify against principles from `rule-advisor`
- [ ] Confirm zero errors and report completion

### Step 4.5: Config Sync (mandatory after every implementation)

- [ ] Invoke `config-sync` agent (using Task tool)
- [ ] Agent detects changed files, maps to affected config areas, proposes updates
- [ ] Review proposed changes — approve, select items, or skip
- [ ] On approval: config-sync writes to both `.claude/skills/` and `.github/instructions/` pairs
- [ ] If config-sync reports "no updates needed", proceed directly to completion

---

## Auto-stop Triggers

Pause work and report status when these conditions occur:

| Condition | Action |
|-----------|--------|
| 5+ file changes detected | Report impact scope to user |
| Same error occurs twice | Re-run rule-advisor, root cause analysis |
| 5 Edit tool uses | Create impact report |
| 3 edits to same file | Consider refactoring |

---

## Error Handling Flow

1. Pause
2. Re-run `rule-advisor`
3. Root cause analysis (5 Whys)
4. Present action plan to user
5. Execute fix after approval

---

## User Confirmation Required

Obtain explicit user confirmation before implementation in these situations:

- Architecture changes (adding new layers, changing responsibilities)
- Adding external dependencies (npm packages, external APIs)
- Breaking changes (existing APIs, data structures, component interfaces)
- Multiple implementation approaches with unclear superiority

---

## Working File Management

Create temporary work files in `./tmp/` directory (project root). Delete upon completion.

---

## Slash Commands Reference

| Command | Purpose | When to Use |
|---------|---------|-------------|
| `/implement` | End-to-end feature development | New features, complex changes |
| `/task` | Single task with skill-based precision | Bug fixes, small changes |
| `/front-build` | Execute from existing work plan | Resume implementation |
| `/review` | Check code compliance vs Vue + standards | Post-implementation |
| `/diagnose` | Root cause analysis workflow | Debugging, troubleshooting |
| `/project-inject` | Set up project-context skill | First time on a new project |
| `/sync-config` | Manually sync agent config files | After merges, manual edits, or bulk refactors |

---

## Tech Stack

- **Framework**: Vue 3.5 (Composition API, `<script setup>`)
- **State**: Pinia
- **Router**: Vue Router 5
- **Build**: Vite
- **Testing**: Vitest + @vue/test-utils (unit) / Cypress (E2E)
- **Lint**: Oxlint + ESLint + Prettier

## Key Commands

```bash
npm run dev          # Start dev server
npm run build        # Production build
npm run test:unit    # Run Vitest unit tests
npm run test:e2e     # Run Cypress E2E tests
npm run lint         # Run oxlint + eslint with auto-fix
npm run format       # Run prettier
```

---

## Code Style

- **Variables**: camelCase, noun, descriptive (`activeUsers` not `list1`)
- **Functions**: camelCase, verb+noun (`getUser`, `makeDestination`)
- **Constants**: UPPER_SNAKE_CASE (`TOTAL_MONTHS_IN_A_YEAR`)
- **Classes/Components**: PascalCase (`UserCard`, `AuthService`)
- **Booleans**: `is/are/has/can/should` prefix (`isActive`, `hasPermission`)
- **No magic numbers**: always name constants
- **No abbreviations**: `onItemClick` not `onItmClk`
- **const/let only**: never `var`
- **Single responsibility**: functions do ONE thing
- **≤2 parameters**: use object+destructuring for 3+
- **No side effects**: functions return values, don't mutate globals
- **DRY**: no duplicate code
