---
name: task
description: Resume the current development task from PROGRESS.md
---

Read `PROGRESS.md` and report the current state:
- Active phase
- Last completed task
- Next task to work on

Then read the next task block from `AGENT_TASKS.md` and ask the user to confirm before starting execution.

If the user says "go", "yes", or "continue" — execute the task following the rules in `CLAUDE.md`.
