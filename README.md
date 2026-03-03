# Agentic Bootstrap

> One command turns a business idea into a fully scaffolded project — with planning docs, atomic tasks, GitHub Issues, and a Claude Code workflow baked in.

---

## What It Does

You run `/bootstrap-project` in Claude Code, answer 7 questions about your idea, and get:

| Output | Description |
|--------|-------------|
| `README.md` | Project overview, architecture, quick start |
| `PLANNING.md` | Architecture Decision Records — why each tech was chosen |
| `EXECUTION.md` | Phase-by-phase build guide with code snippets |
| `TECH_STACK.md` | Technology deep dives tailored to your stack |
| `AGENT_TASKS.md` | 20–30 atomic tasks the agent executes one at a time |
| `PROGRESS.md` | Session-to-session tracker — agent updates this after every task |
| `CLAUDE.md` | Auto-loaded workflow rules — no copy-pasting ever |
| `docs/API_REFERENCE.md` | Full API spec with request/response examples |
| `scripts/create_github_issues.sh` | Creates all tasks as GitHub Issues with phase labels |
| `.claude/skills/task/SKILL.md` | `/task` command for mid-session resume |
| `.gitignore` | Stack-appropriate gitignore |

Then the agent pushes to GitHub, creates all issues, and you're ready to code.

---

## Install

### Option A — One command (recommended)

```bash
curl -fsSL https://raw.githubusercontent.com/hpnssflw/agentic-bootstrap/main/scripts/install.sh | bash
```

This copies the skill to `~/.claude/skills/bootstrap-project/` on Mac/Linux.

**Windows (Git Bash):**
```bash
curl -fsSL https://raw.githubusercontent.com/hpnssflw/agentic-bootstrap/main/scripts/install.sh | bash
```

### Option B — Manual

```bash
# Clone this repo
git clone https://github.com/hpnssflw/agentic-bootstrap.git

# Copy the skill to your global Claude skills directory
# Mac/Linux:
cp -r agentic-bootstrap/.claude/skills/bootstrap-project ~/.claude/skills/

# Windows (Git Bash):
cp -r agentic-bootstrap/.claude/skills/bootstrap-project /c/Users/$USERNAME/.claude/skills/
```

### Option C — Use as GitHub Template

1. Click **"Use this template"** on the GitHub repo page
2. Create your new repo
3. Clone it and run `bash scripts/install.sh`

---

## Usage

### Start a new project from scratch

Open Claude Code in any empty directory:

```bash
mkdir my-new-project && cd my-new-project
claude
```

Then type:

```
/bootstrap-project
```

Claude asks 7 questions:

```
1. Project name
2. Business description (2-3 sentences)
3. Core features (bullet list)
4. Tech stack (or "recommend")
5. GitHub repo URL
6. Timeline in weeks
7. Experience level (beginner / mid / senior)
```

Answer them → everything is generated → pushed to GitHub → issues created.

### Resume a session on an existing bootstrapped project

```bash
cd my-project
claude
```

Claude auto-reads `CLAUDE.md` → checks `PROGRESS.md` → tells you what's next → waits for "go".

Or trigger manually:

```
/task
```

---

## The Workflow Loop

```
New session
    │
    ▼
Claude reads CLAUDE.md (auto)
    │
    ▼
Claude reads PROGRESS.md → "Next: TASK-003"
    │
    ▼
"Continue with TASK-003: Input Schemas?" → you say "go"
    │
    ▼
Claude executes task → verifies acceptance criteria
    │
    ▼
Claude updates PROGRESS.md ✓
Claude: git commit "TASK-003: input pydantic schemas"
Claude: gh issue close 3
    │
    ▼
"TASK-004 is next. Continue?" → repeat
```

---

## Design Principles

1. **One task at a time** — the agent never skips ahead
2. **Acceptance criteria are testable** — never "it should work"
3. **PROGRESS.md is the memory** — no context lost between sessions
4. **Git commits = checkpoints** — every task has a traceable commit
5. **GitHub Issues = visibility** — stakeholders see progress without asking

---

## Repository Structure

```
agentic-bootstrap/
├── README.md                              ← You are here
├── FRAMEWORK.md                           ← Pattern documentation
├── .claude/
│   └── skills/
│       ├── bootstrap-project/
│       │   └── SKILL.md                   ← /bootstrap-project command
│       └── task/
│           └── SKILL.md                   ← /task command
└── scripts/
    └── install.sh                         ← One-command installer
```

---

## Adapts to Any Stack

The bootstrap skill generates stack-appropriate content. Works with:

| Backend | Frontend | AI Layer | Database |
|---------|----------|----------|----------|
| FastAPI | Next.js | Claude / Anthropic | PostgreSQL |
| Django | React | Gemini | MongoDB |
| Express | Vue | OpenAI | SQLite |
| NestJS | None | None | Redis |

If no AI layer: skips RAG, agent, prompt sections automatically.
If no frontend: skips dashboard sections automatically.

---

## Built From

This framework was extracted from [AI Route Intelligence](https://github.com/hpnssflw/route-intelli) — a logistics optimization system combining FastAPI + Gemini + FAISS + OR-Tools + Next.js, built entirely with agentic coding.
