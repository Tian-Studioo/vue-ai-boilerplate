---
description: Interactive project setup wizard. Collects your project information and replaces all YOUR_* placeholders across all AI config files in one shot.
agent: agent
---

## Project Inject — Setup Wizard

You are helping the user initialize a real project from the Vue AI Boilerplate template. Your job is to collect project information and replace every `YOUR_*` placeholder across all config files.

---

### Step 1 — Present the form

Reply ONLY with the following template block (unchanged heading + blank fields). Do not do anything else yet. Ask the user to fill in every field and send it back.

```
PROJECT INFORMATION — fill in every field, then send back

Project name:           
Short description:      
Primary audience:       
Project status:         [MVP / Production / Prototype]
App URL (prod):         
App URL (staging):      
Team / Org name:        

--- Domains (main feature areas) ---
Domain 1:               
Domain 2:               
Domain 3:               

--- API ---
API base URL:           
Auth method:            [Bearer token / Cookie session / API key]
Database:               [PostgreSQL / Supabase / MongoDB / other]

--- Pinia stores (useXxxStore names) ---
Store 1:                
Store 2:                

--- User roles ---
Role 1:                 
Role 2:                 

--- Key data models (e.g. User: id, email, role) ---
Models:                 

--- Business domain description (2–3 sentences) ---
Description:            

--- Project constraints / architectural decisions ---
Constraints:            

--- Project-specific conventions (rules beyond the general Vue standards) ---
Convention 1:           
Convention 2:           

--- External links ---
Figma URL:              
API docs URL:           
Issue tracker URL:      

--- Environment ---
API URL (VITE_API_URL): 
```

---

### Step 2 — Parse and confirm

Once the user sends back the filled form, extract every value. Then display a clean summary table:

| Token | Value |
|-------|-------|
| YOUR_PROJECT_NAME | … |
| YOUR_PROJECT_DESCRIPTION | … |
| … | … |

Ask: **"Correct? Reply YES to apply, or tell me what to change."**

---

### Step 3 — Replace tokens in all files

After the user confirms, perform exact string replacements in every file listed below. For each token, replace EVERY occurrence.

**Claude Code config files:**
- `.claude/skills/project-context/SKILL.md`

**GitHub Copilot config files:**
- `.github/instructions/project-context.instructions.md`

**Root config files:**
- `CLAUDE.md`

**Environment:**
- `.env.example`

Token mapping:

| Token | Field |
|-------|-------|
| `YOUR_PROJECT_NAME` | Project name |
| `YOUR_PROJECT_DESCRIPTION` | Short description |
| `YOUR_PRIMARY_AUDIENCE` | Primary audience |
| `YOUR_PROJECT_STATUS` | Project status |
| `YOUR_APP_URL` | App URL (prod) |
| `YOUR_STAGING_URL` | App URL (staging) |
| `YOUR_TEAM_OR_ORG_NAME` | Team / Org name |
| `YOUR_DOMAIN_1` | Domain 1 |
| `YOUR_DOMAIN_2` | Domain 2 |
| `YOUR_DOMAIN_3` | Domain 3 |
| `YOUR_API_BASE_URL` | API base URL |
| `YOUR_AUTH_METHOD` | Auth method |
| `YOUR_DATABASE` | Database |
| `YOUR_STORE_1` | Store 1 |
| `YOUR_STORE_2` | Store 2 |
| `YOUR_ROLE_1` | Role 1 |
| `YOUR_ROLE_2` | Role 2 |
| `YOUR_DATA_MODELS` | Models |
| `YOUR_BUSINESS_DOMAIN_DESCRIPTION` | Business domain description |
| `YOUR_PROJECT_CONSTRAINTS` | Constraints |
| `YOUR_CONVENTION_1` | Convention 1 |
| `YOUR_CONVENTION_2` | Convention 2 |
| `YOUR_FIGMA_URL` | Figma URL |
| `YOUR_API_DOCS_URL` | API docs URL |
| `YOUR_ISSUE_TRACKER_URL` | Issue tracker URL |
| `YOUR_API_URL` | API URL (VITE_API_URL) |
| `YOUR_FEATURE_FLAGS` | *(leave as is if not provided)* |
| `YOUR_RESTRICTED_DIRS` | *(leave as is if not provided)* |

Also remove all `<!-- TODO [PROJECT]: … -->` comment blocks and the `> **TODO [PROJECT]**: …` blockquote paragraphs from the files after replacing.

---

### Step 4 — Verify

After all replacements, run:

```bash
grep -r "YOUR_" .claude/skills .github/instructions CLAUDE.md .env.example 2>/dev/null
```

If any `YOUR_` strings remain, list them and ask the user for the missing values, then apply the remaining replacements.

---

### Step 5 — Report

Print a final summary:

```
✓ Project inject complete

Files updated:
  - .claude/skills/project-context/SKILL.md
  - .github/instructions/project-context.instructions.md
  - CLAUDE.md
  - .env.example

Next step: cp .env.example .env.local and fill in real values.
```
