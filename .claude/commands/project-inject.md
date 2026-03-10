---
name: project-inject
description: Interactive setup wizard that fills all YOUR_* placeholder tokens in the project-context skill for both EN and VN languages. Run this ONCE when starting a real project from this template. Guides you through each placeholder with examples.
---

# /project-inject — Project Context Setup Wizard

## Purpose

This command replaces all `YOUR_*` placeholder tokens in the `project-context/SKILL.md` files with real project information. It must be run once when initializing a real project from this template.

---

## Interview Questions

Ask the user each question, then collect all answers before making any edits:

### Basic Info
1. **Project name**: What is the official name of this project?
   - Example: `E-Commerce Admin Dashboard`

2. **Project description**: One sentence describing what this project does.
   - Example: `Internal tool for managing product catalog and orders for [Company] store`

3. **Primary audience**: Who are the main users?
   - Example: `Store managers and inventory staff`

4. **Project status**: What is the current stage?
   - Options: `MVP` / `Production` / `Prototype` / `In Development`

### Domain Information
5. **Main domains/features**: List the 3-5 major feature areas.
   - Example: `Authentication, Product Management, Order Processing, Analytics Dashboard`

### Backend / API
6. **API base URL**: What is the API base URL?
   - Example: `https://api.company.com/v1` or `http://localhost:8080/api`

7. **Auth method**: How does the frontend authenticate?
   - Options: `Bearer token (JWT)` / `HTTP-only cookie session` / `API key header`

8. **Database** (informational): What database does the backend use?
   - Example: `PostgreSQL` / `MongoDB` / `Supabase`

9. **Key API endpoints**: List the most important endpoints (5-10).
   - Example: `GET /auth/me, POST /auth/login, GET /products, POST /products`

### State Management
10. **Main Pinia stores**: What stores will the app need?
    - Example: `useAuthStore (user session), useProductStore (catalog), useCartStore (cart)`

### Project Conventions
11. **Special conventions**: Any project-specific rules beyond the default Vue standards?
    - Example: `All API calls go through src/services/api/. Error messages use i18n keys.`

### External Resources
12. **Figma URL**: Design file link (or `none`)
13. **API docs URL**: Backend API documentation URL (or `none`)
14. **Issue tracker**: Project board URL (or `none`)

---

## After Collecting Answers

Update both files:
1. `.claude/skills-en/project-context/SKILL.md`
2. `.claude/skills-vn/project-context/SKILL.md`

Also update the active skill if language is set:
```bash
cat .claudelang   # check active language
```
Then update `.claude/skills/project-context/SKILL.md` (active copy).

Replace each `YOUR_*` token with the collected answer.
Remove all `# TODO [PROJECT]:` comment blocks after replacement.

---

## Final Confirmation

After updating, display a summary:

```
## Project Context Updated ✓

Project: [name]
Files updated:
  - .claude/skills-en/project-context/SKILL.md
  - .claude/skills-vn/project-context/SKILL.md
  - .claude/skills/project-context/SKILL.md (active)

Placeholders replaced: [count]

You can now use /implement, /task, and other commands
with full project-specific context loaded.
```
