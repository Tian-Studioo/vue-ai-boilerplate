---
name: project-context
description: Project-specific prerequisites and context for AI accuracy. Set up via /project-inject command. Read at the start of every session to improve execution accuracy and avoid generic assumptions about the project.
---

# Project Context

> **TODO [PROJECT]**: This file is a PLACEHOLDER.  
> Run `/project-inject` in Claude Code to fill this with your actual project details.  
> Until filled, AI agents will use generic Vue best practices without project-specific knowledge.

---

## Project Identity

```
Project Name:    YOUR_PROJECT_NAME
Description:     YOUR_PROJECT_DESCRIPTION
Version:         0.0.0
URL (prod):      YOUR_APP_URL
URL (staging):   YOUR_STAGING_URL
Team/Org:        YOUR_TEAM_OR_ORG_NAME
```

---

## Core Business Domain

<!-- TODO [PROJECT]: Describe what this app does in 2-3 sentences.
Example: "A SaaS dashboard for managing e-commerce inventory across multiple warehouses.
Users are warehouse managers who track stock levels and generate purchase orders."
-->

YOUR_BUSINESS_DOMAIN_DESCRIPTION

---

## Key User Roles

<!-- TODO [PROJECT]: List the user types/roles in this system.
Example:
- Admin: can manage users, settings, billing
- Manager: can view reports, approve orders
- Viewer: read-only access to dashboards
-->

- YOUR_ROLE_1
- YOUR_ROLE_2

---

## Data Models (Key Entities)

<!-- TODO [PROJECT]: List the primary data entities your app works with.
Example:
- User: id, email, role, createdAt
- Product: id, name, sku, price, stock
- Order: id, userId, items[], status, totalAmount
-->

YOUR_DATA_MODELS

---

## API Integration

<!-- TODO [PROJECT]: Describe your backend/API setup.
Example:
- REST API at https://api.example.com/v1
- Auth: JWT Bearer tokens (stored in localStorage)
- Base URL set via VITE_API_URL env var
-->

```
API Base URL: import.meta.env.VITE_API_URL
Auth Method:  YOUR_AUTH_METHOD
```

---

## Important Constraints and Decisions

<!-- TODO [PROJECT]: List architectural decisions, known limitations, or things AI should be aware of.
Example:
- Do NOT use the legacy /v1/users endpoint, always use /v2/users
- The `useAuthStore` must be initialized before any other store
- All dates stored as UTC, displayed in user's local timezone
-->

YOUR_PROJECT_CONSTRAINTS

---

## Feature Flags / Special Configuration

<!-- TODO [PROJECT]: List any feature flags, environment-specific config, or special setup.
Example:
- VITE_ENABLE_ANALYTICS: enables Google Analytics in production
- VITE_MOCK_API: use MSW mock server in development
-->

YOUR_FEATURE_FLAGS

---

## Directories to Avoid

<!-- TODO [PROJECT]: List directories AI should NOT modify without confirmation.
Example:
- src/legacy/ — old code being deprecated, do not extend
- src/vendor/ — third-party code, do not modify
-->

YOUR_RESTRICTED_DIRS

---

## How to Use /project-inject

Run this slash command in Claude Code to replace this file with your actual project context:

```
/project-inject
```

Claude will ask you questions and generate a filled version of this file tailored to your specific project.
