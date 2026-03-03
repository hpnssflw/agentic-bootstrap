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

## Execution flow (enforce for every task)

1. **Branch** — before writing any code:
   ```
   git checkout main && git pull
   git checkout -b task/NNN-short-description
   ```

2. **Code** — implement the task, following `CLAUDE.md` code style rules.

3. **Verify** — run the acceptance criteria from `AGENT_TASKS.md`. Do not proceed if they fail.

4. **Update PROGRESS.md** — check off the task, set "Last Completed Task" and "Next Task", append to Completed Tasks Log.

5. **Commit** (task branch only, specific files):
   ```
   git add <only task files>
   git commit -m "TASK-NNN: short description"
   ```

6. **Push**:
   ```
   git push -u origin task/NNN-short-description
   ```

7. **Open PR** — use `gh pr create` with `Closes #ISSUE_NUMBER` in the body:
   ```
   gh pr create \
     --title "TASK-NNN: short description" \
     --body "Closes #ISSUE_NUMBER

   ## What
   Brief description of what was implemented.

   ## Acceptance criteria met
   - [ ] criterion 1
   - [ ] criterion 2"
   ```

8. **Merge PR**:
   ```
   gh pr merge --squash --auto
   ```
   The issue closes automatically when the PR merges (via `Closes #N`).

9. **Switch back to main**:
   ```
   git checkout main && git pull
   ```
