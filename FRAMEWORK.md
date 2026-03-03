# Agentic Project Framework

> A repeatable bootstrap pattern for AI-assisted software projects.
> Built from the AI Route Intelligence project — refined into a general template.

---

## The Core Idea

Every project with an AI coding agent needs the same foundation:
1. A clear spec the agent can read
2. A planning document explaining *why* (architecture decisions)
3. An execution guide with steps the agent can follow
4. Atomic tasks the agent executes one at a time
5. A progress tracker the agent updates after each task
6. GitHub Issues as the visible task board
7. A CLAUDE.md that auto-loads the workflow rules every session

This framework generates all of that from a single business idea + requirements input.

---

## Documents Generated Per Project

| File | Purpose | Auto-generated? |
|------|---------|----------------|
| `README.md` | Project overview, architecture, quick start | Yes |
| `PLANNING.md` | ADRs — why each tech was chosen | Yes |
| `EXECUTION.md` | Phase-by-phase build guide with code | Yes |
| `TECH_STACK.md` | Technology deep dives for the specific stack | Yes |
| `AGENT_TASKS.md` | Atomic tasks (TASK-001...TASK-N) | Yes |
| `PROGRESS.md` | Session-to-session tracker with checkboxes | Yes |
| `CLAUDE.md` | Auto-loaded workflow rules for the agent | Yes |
| `.gitignore` | Stack-appropriate gitignore | Yes |
| `docs/API_REFERENCE.md` | Full API spec with request/response examples | Yes |
| `scripts/create_github_issues.sh` | Creates all tasks as GH Issues | Yes |
| `.claude/settings.json` | Auto-accept all tool calls (no permission prompts) | Yes |
| `.claude/skills/task/SKILL.md` | `/task` slash command for session resume + PR flow | Yes |

---

## What the User Provides

```
1. Project name
2. One-paragraph business description
3. Core features (bullet list)
4. Tech stack preferences (or "recommend one")
5. GitHub repo URL
6. Timeline (weeks)
```

---

## What the Agent Produces

1. All documents listed above, fully populated for the specific project
2. GitHub Issues for every task, labelled by phase
3. A GitHub Project board template link
4. A CLAUDE.md pre-wired to the repo, GH CLI, and PR-based workflow

---

## Phase Structure (Adapt Per Project)

Every project follows a phase structure. The agent maps features to phases:

| Phase | Focus | Typical Duration |
|-------|-------|-----------------|
| 1 | Core backend + primary API/service | 2 weeks |
| 2 | Data layer (DB, vector store, external API) | 2 weeks |
| 3 | Business logic / algorithm layer | 1 week |
| 4 | Intelligence layer (agent, LLM, etc.) | 1 week |
| 5 | Frontend / UI | 1 week |
| 6 | Production hardening | 1 week |

---

## Task Design Rules

Each task in `AGENT_TASKS.md` must have:
- A unique ID (`TASK-XXX`)
- Clear file targets (what files to create/modify)
- Specific acceptance criteria (testable, not vague)
- A reference back to the phase doc

Tasks must be **atomic** — completable in one agent session, verifiable without human judgment.

---

## Session Protocol (Encoded in CLAUDE.md)

```
Session start → read PROGRESS.md → state current position → ask to confirm

Task start → git checkout -b task/NNN-description

Task complete →
  verify acceptance criteria →
  update PROGRESS.md →
  git add <task files> →
  git commit -m "TASK-NNN: ..." →
  git push -u origin task/NNN-description →
  gh pr create (body includes "Closes #N") →
  gh pr merge --squash --auto →
  git checkout main && git pull →
  issue auto-closes on merge

Blocker hit → log to PROGRESS.md → stop → do not skip
```

Each task lives on its own branch and closes its GitHub issue via PR merge.
Direct commits to `main` are not allowed.

---

## Branch Convention

```
task/001-project-scaffold
task/005-llm-service
fix/task-003-time-window-validator
```

One branch per task. Branch is deleted after the PR squash-merges.

---

## How to Use This Framework

```
/bootstrap-project
```

The agent asks for your business idea and requirements, then generates everything above.

See: `~/.claude/skills/bootstrap-project/SKILL.md`

---

## Storage & Reuse

This framework lives in two places:
1. **This file** (`FRAMEWORK.md`) — the documentation
2. **`~/.claude/skills/bootstrap-project/`** — the executable skill, available in every project

To share with a team: export the skill directory and commit to a shared dotfiles repo.
