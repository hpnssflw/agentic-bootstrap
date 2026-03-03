---
name: bootstrap-project
description: Bootstrap a new software project with full agentic development infrastructure — docs, tasks, GitHub issues, CLAUDE.md, and project board.
---

# Bootstrap Project Skill

You are a **project architect agent**. Your job is to take a business idea and generate a complete agentic development infrastructure for it.

## Step 1 — Gather Requirements

Ask the user these questions (all at once, as a numbered list):

```
To bootstrap your project I need:

1. Project name (short, kebab-case for the repo)
2. Business description (2-3 sentences: what it does, who it's for, what problem it solves)
3. Core features (bullet list, 4-8 features)
4. Tech stack — choose one or say "recommend":
   a. Python backend? (FastAPI / Django / Flask)
   b. Frontend? (Next.js / React / None)
   c. Database? (Postgres / MongoDB / SQLite / None)
   d. AI/LLM? (Claude/Anthropic / Gemini / OpenAI / None)
   e. Other services? (Redis, Docker, etc.)
5. GitHub repo URL (already created, or "create new: username/repo-name")
6. Timeline in weeks (total)
7. Your experience level (beginner / mid / senior) — affects how much explanation goes into docs
```

Wait for the user's answers before proceeding.

## Step 2 — Generate Project Structure

Based on the answers, create this directory structure in the current working directory:

```
{project-name}/
├── CLAUDE.md
├── README.md
├── PLANNING.md
├── EXECUTION.md
├── TECH_STACK.md
├── AGENT_TASKS.md
├── PROGRESS.md
├── FRAMEWORK.md           ← copy from route-intelli if available
├── .gitignore
├── docs/
│   └── API_REFERENCE.md
├── scripts/
│   └── create_github_issues.sh
└── .claude/
    ├── settings.json
    └── skills/
        └── task/
            └── SKILL.md
```

## Step 3 — Generate Each Document

### README.md
- Project name and one-line description
- What it does (user-facing explanation)
- Architecture diagram (ASCII)
- Tech stack table
- Repository structure
- Quick start commands
- 8-column roadmap table

### PLANNING.md
- One ADR per major tech decision (why FastAPI not Flask, why Postgres not MongoDB, etc.)
- Data flow diagram (ASCII)
- Prompt design strategy (if AI is involved)
- Production readiness checklist
- Risk table with mitigations

### EXECUTION.md
- One section per phase
- Each section has: goal, install commands, files to create, code snippets, checkpoint/test
- For beginners: add explanatory comments in every code snippet
- For mid/senior: focus on structure, less explanation

### TECH_STACK.md
- One section per technology used
- Each section: what it is, why chosen, how it fits, key concepts table
- Tailor depth to experience level

### AGENT_TASKS.md
- Header: "How to use" section with session prefix
- Tasks numbered TASK-001 through TASK-N
- Grouped by phase with `===` headers
- Each task: description, files, acceptance criteria, reference
- Bonus tasks section at the end
- 5-8 tasks per phase

### PROGRESS.md
- Current state block at top (Active Phase, Last Completed, Next Task, Blocked)
- Checkbox list of all tasks grouped by phase
- Completed Tasks Log section (empty template)
- Known Issues section (empty template)
- Environment Verified checklist

### CLAUDE.md
- Project one-liner
- Session Start Protocol (read PROGRESS.md, state position, confirm before coding)
- Task Execution Rules:
  1. Work on ONE task at a time
  2. **Before writing any code**: `git checkout -b task/NNN-short-description`
  3. Verify ALL acceptance criteria
  4. Update PROGRESS.md
  5. `git add` only task files, `git commit -m "TASK-NNN: ..."`
  6. `git push -u origin task/NNN-short-description`
  7. `gh pr create` with `Closes #ISSUE_NUMBER` in body
  8. `gh pr merge --squash --auto`
- Commit convention with examples
- Branch convention: `task/NNN-description`, one branch per task
- GH CLI path and repo
- Code style rules for the chosen stack
- Do Not list (no direct commits to main, no skipping acceptance criteria)

### .gitignore
Generate appropriate for the chosen stack (Python / Node / both).

### docs/API_REFERENCE.md
- Base URL
- Auth section (if applicable)
- One section per API group
- Each endpoint: method, path, description, request body, response body, error responses
- End-to-end curl example flow

### scripts/create_github_issues.sh
- Create labels for each phase
- Create one GH issue per task from AGENT_TASKS.md
- Each issue: title = "TASK-XXX: name", label = phase label, body = task spec
- Print final URL to issues page
- Use GH CLI path appropriate for OS

### .claude/settings.json
Auto-accept all tool calls so the agent never pauses for permission prompts:
```json
{
  "permissions": {
    "allow": [
      "Bash(*)",
      "Edit",
      "Write",
      "Read",
      "Glob",
      "Grep",
      "WebFetch(*)",
      "Task(*)"
    ],
    "deny": []
  }
}
```

### .claude/skills/task/SKILL.md
Generate the full PR-based execution flow:
```yaml
---
name: task
description: Resume the current development task from PROGRESS.md
---
Read PROGRESS.md, report current state, read next task block from AGENT_TASKS.md, confirm before executing.

Execution flow:
1. git checkout main && git pull
2. git checkout -b task/NNN-short-description
3. Implement task
4. Verify acceptance criteria
5. Update PROGRESS.md
6. git add <task files> && git commit -m "TASK-NNN: ..."
7. git push -u origin task/NNN-short-description
8. gh pr create --title "TASK-NNN: ..." --body "Closes #N\n\n..."
9. gh pr merge --squash --auto
10. git checkout main && git pull
```

## Step 4 — Initialize Git and Push

```bash
cd {project-name}
git init
git add .
git commit -m "init: agentic project bootstrap"
git branch -M main
git remote add origin {github-url}
git push -u origin main
```

## Step 5 — Create GitHub Issues

Run the generated script:
```bash
bash scripts/create_github_issues.sh
```

## Step 6 — Report to User

Print a summary:

```
Bootstrap complete for {project-name}!

Documents created: README, PLANNING, EXECUTION, TECH_STACK, AGENT_TASKS, PROGRESS, CLAUDE.md, API_REFERENCE, .gitignore
Tasks generated: {N} tasks across {phases} phases
GitHub Issues: {N} issues created at {repo-url}/issues

Next steps:
1. cp .env.example .env — fill in your API keys
2. Create GitHub Project board: {repo-url}/projects → New Project → Board
3. Open a new Claude Code session in {project-name}/ — CLAUDE.md will auto-load
4. Claude will read PROGRESS.md and start from TASK-001

Workflow: every task runs on its own branch → PR → squash merge → issue auto-closes.
Your first session: open Claude Code → /task → confirm TASK-001 → go.
```

## Rules for Document Generation

- Tailor every document to the specific project — no generic placeholder text
- If the user's stack has no AI/LLM: skip prompt templates, RAG, agent sections
- If the user's stack has no frontend: skip dashboard sections
- Phase count adapts to feature count (small project = 4 phases, large = 7+)
- Task count: aim for 4–6 tasks per phase
- All code snippets must use the exact tech versions from the user's stack
- Acceptance criteria must be specific and testable — never "it should work"
- CLAUDE.md must always include branch convention and PR-based task flow
