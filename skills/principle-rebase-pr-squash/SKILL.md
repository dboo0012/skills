---
name: principle-rebase-pr-squash
description: "Apply to every branch delivery. Rebase onto current origin/main, push the branch only, land through the GitHub PR squashed. Never merge locally, never push main, unless the repo ships to main."
disable-model-invocation: true
---

# Rebase, PR, squash

The delivery sequence for every repository, except one whose `AGENTS.md` says it
ships to main. That repo commits on main and pushes main directly, after a
`git pull --ff-only` and never with force.

1. **Work in the feature worktree.** Commit freely as you go.
2. **Rebase onto current `origin/main`** when implementation is complete.
   Resolve every conflict in the worktree.
3. **Promote** the branch into the main worktree, per
   **principle-promote-to-the-main-worktree**.
4. **Push the feature branch only.** Never main.
5. **Open the PR** with `gh pr create`.
6. **Land through it, squashed** (`gh pr merge --squash`), on the operator's word. Never a local merge.
7. **Clean up** the worktree.

**Why the PR and not a local merge:** the review request is the record. Squash
keeps main linear. Nothing reaches main that review did not see, and no local
operation can put a commit there.

**Never:**

- `git merge` onto main from a worktree, fast-forward or otherwise.
- `git push` to main.
- Mutating local main at all. It tracks the remote and nothing else.

Push only the feature branch, and only from the **Opening a PR** step of a playbook or
when the operator asks.
