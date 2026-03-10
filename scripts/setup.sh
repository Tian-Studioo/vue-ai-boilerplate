#!/usr/bin/env bash
# =============================================================================
# setup.sh — Project initializer for vue-ai-boilerplate
#
# Run ONCE right after cloning:
#   bash scripts/setup.sh
#
# What this script does:
#   1. Collects core project info interactively
#   2. Replaces YOUR_* placeholders in config/AI files
#   3. Updates package.json name and index.html title
#   4. Creates .env.local from .env.example
#   5. Installs npm dependencies
#   6. Resets git history and makes initial commit
#   7. (Optional) Sets a new git remote
# =============================================================================

set -euo pipefail

# ── Colors ──────────────────────────────────────────────────────────────────
RED='\033[0;31m'
GREEN='\033[0;32m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
BOLD='\033[1m'
RESET='\033[0m'

# ── Helpers ──────────────────────────────────────────────────────────────────
info()    { echo -e "${CYAN}ℹ ${RESET}$*"; }
success() { echo -e "${GREEN}✓ ${RESET}$*"; }
warn()    { echo -e "${YELLOW}⚠ ${RESET}$*"; }
error()   { echo -e "${RED}✗ ${RESET}$*" >&2; }
prompt()  { echo -e "${BOLD}$*${RESET}"; }

replace_in_file() {
  local file="$1"
  local placeholder="$2"
  local value="$3"

  if [[ ! -f "$file" ]]; then
    warn "File not found, skipping: $file"
    return
  fi

  # Escape special characters for sed
  local escaped_value
  escaped_value=$(printf '%s\n' "$value" | sed 's/[[\.*^$()+?{|]/\\&/g; s/]/\\]/g')

  if grep -qF "$placeholder" "$file"; then
    sed -i '' "s|${placeholder}|${escaped_value}|g" "$file"
  fi
}

# ── Guard: must run from project root ────────────────────────────────────────
if [[ ! -f "package.json" ]] || [[ ! -d "src" ]]; then
  error "Run this script from the project root directory."
  exit 1
fi

# ── Guard: only run once ─────────────────────────────────────────────────────
if [[ ! -f ".env.example" ]]; then
  error ".env.example not found. Is this the vue-ai-boilerplate?"
  exit 1
fi

echo ""
echo -e "${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo -e "${BOLD}   Vue AI Boilerplate — Project Setup              ${RESET}"
echo -e "${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo ""
info "This will initialize your project from the boilerplate."
info "Press Enter to keep the default value shown in [brackets]."
echo ""

# ── Collect project info ──────────────────────────────────────────────────────
prompt "Project name (kebab-case, e.g. my-app):"
read -r PROJECT_NAME
PROJECT_NAME="${PROJECT_NAME:-my-app}"

prompt "Project description (one sentence):"
read -r PROJECT_DESCRIPTION
PROJECT_DESCRIPTION="${PROJECT_DESCRIPTION:-A Vue 3 application}"

prompt "Team / Org name:"
read -r TEAM_NAME
TEAM_NAME="${TEAM_NAME:-My Team}"

prompt "Production URL (e.g. https://app.example.com) [leave blank if unknown]:"
read -r APP_URL
APP_URL="${APP_URL:-https://YOUR_APP_URL}"

prompt "Staging URL [leave blank if unknown]:"
read -r STAGING_URL
STAGING_URL="${STAGING_URL:-https://YOUR_STAGING_URL}"

prompt "API base URL (e.g. https://api.example.com/v1) [leave blank if unknown]:"
read -r API_URL
API_URL="${API_URL:-https://YOUR_API_URL}"

prompt "Auth method (e.g. Bearer token / Cookie session / API key) [Bearer token]:"
read -r AUTH_METHOD
AUTH_METHOD="${AUTH_METHOD:-Bearer token}"

echo ""
info "Git remote URL (e.g. https://github.com/you/my-app.git)"
prompt "Leave blank to skip:"
read -r GIT_REMOTE
echo ""

# ── Confirmation ──────────────────────────────────────────────────────────────
echo -e "${BOLD}Summary:${RESET}"
echo "  Project name   : $PROJECT_NAME"
echo "  Description    : $PROJECT_DESCRIPTION"
echo "  Team/Org       : $TEAM_NAME"
echo "  App URL        : $APP_URL"
echo "  API URL        : $API_URL"
echo "  Auth method    : $AUTH_METHOD"
[[ -n "$GIT_REMOTE" ]] && echo "  Git remote     : $GIT_REMOTE"
echo ""
prompt "Proceed? [Y/n]"
read -r CONFIRM
CONFIRM="${CONFIRM:-Y}"
if [[ ! "$CONFIRM" =~ ^[Yy]$ ]]; then
  info "Aborted."
  exit 0
fi
echo ""

# ── Step 1: Replace placeholders ──────────────────────────────────────────────
info "[1/5] Replacing placeholders..."

# CLAUDE.md
replace_in_file "CLAUDE.md" "YOUR_PROJECT_NAME"    "$PROJECT_NAME"
replace_in_file "CLAUDE.md" "YOUR_PROJECT_DESCRIPTION" "$PROJECT_DESCRIPTION"
replace_in_file "CLAUDE.md" "YOUR_APP_URL"         "$APP_URL"
replace_in_file "CLAUDE.md" "YOUR_TEAM_OR_ORG_NAME" "$TEAM_NAME"

# .claude/skills/project-context/SKILL.md
replace_in_file ".claude/skills/project-context/SKILL.md" "YOUR_PROJECT_NAME"    "$PROJECT_NAME"
replace_in_file ".claude/skills/project-context/SKILL.md" "YOUR_PROJECT_DESCRIPTION" "$PROJECT_DESCRIPTION"
replace_in_file ".claude/skills/project-context/SKILL.md" "YOUR_APP_URL"         "$APP_URL"
replace_in_file ".claude/skills/project-context/SKILL.md" "YOUR_STAGING_URL"     "$STAGING_URL"
replace_in_file ".claude/skills/project-context/SKILL.md" "YOUR_TEAM_OR_ORG_NAME" "$TEAM_NAME"
replace_in_file ".claude/skills/project-context/SKILL.md" "YOUR_AUTH_METHOD"     "$AUTH_METHOD"

# .github/instructions/project-context.instructions.md
replace_in_file ".github/instructions/project-context.instructions.md" "YOUR_PROJECT_NAME"    "$PROJECT_NAME"
replace_in_file ".github/instructions/project-context.instructions.md" "YOUR_PROJECT_DESCRIPTION" "$PROJECT_DESCRIPTION"
replace_in_file ".github/instructions/project-context.instructions.md" "YOUR_PRIMARY_AUDIENCE" "End users"
replace_in_file ".github/instructions/project-context.instructions.md" "YOUR_API_BASE_URL"    "$API_URL"
replace_in_file ".github/instructions/project-context.instructions.md" "YOUR_AUTH_METHOD"     "$AUTH_METHOD"
replace_in_file ".github/instructions/project-context.instructions.md" "YOUR_API_URL"         "$API_URL"

# package.json — name field
replace_in_file "package.json" "vue-ai-boilerplate" "$PROJECT_NAME"

# index.html — title
replace_in_file "index.html" "Vite App" "$PROJECT_NAME"

success "Placeholders replaced."

# ── Step 2: Create .env.local ─────────────────────────────────────────────────
info "[2/5] Creating .env.local..."

if [[ -f ".env.local" ]]; then
  warn ".env.local already exists, skipping."
else
  sed "s|YOUR_API_URL|${API_URL}|g; s|YOUR_PROJECT_NAME|${PROJECT_NAME}|g" .env.example > .env.local
  success ".env.local created."
fi

# ── Step 3: Install dependencies ─────────────────────────────────────────────
info "[3/5] Installing dependencies (npm install)..."
npm install --silent
success "Dependencies installed."

# ── Step 4: Reset git history ────────────────────────────────────────────────
info "[4/5] Resetting git history..."

if [[ -d ".git" ]]; then
  rm -rf .git
  info "Old git history removed."
fi

git init -q
git add .
git commit -q -m "chore: initial project from vue-ai-boilerplate"
success "Git initialized with clean history."

# ── Step 5: Set git remote (optional) ────────────────────────────────────────
info "[5/5] Git remote..."
if [[ -n "$GIT_REMOTE" ]]; then
  git remote add origin "$GIT_REMOTE"
  success "Remote set: $GIT_REMOTE"
  echo ""
  info "To push your first commit:"
  echo "  git push -u origin main"
else
  info "No remote set. Add one later with:"
  echo "  git remote add origin <your-repo-url>"
fi

# ── Done ──────────────────────────────────────────────────────────────────────
echo ""
echo -e "${GREEN}${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo -e "${GREEN}${BOLD}   Setup complete! Project: ${PROJECT_NAME}${RESET}"
echo -e "${GREEN}${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo ""
echo "Next steps:"
echo "  1. Edit .env.local with your real environment values"
echo "  2. Fill in remaining placeholders in AI config files:"
echo "     - .claude/skills/project-context/SKILL.md"
echo "     - .github/instructions/project-context.instructions.md"
echo "  3. Start the dev server: npm run dev"
echo ""
