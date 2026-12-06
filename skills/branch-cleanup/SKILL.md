---
name: branch-cleanup
description: After a feature branch's PR has merged, delete the local branch and switch the primary worktree back to the default branch. Gated on explicit approval, local only. Use for /branch-cleanup, or "clean up the merged branch".
disable-model-invocation: true
---

# Branch cleanup

Clean up a feature branch **after its PR merged**. Deletes the **local** branch only. `gh pr merge --delete-branch` already removed the remote one; if it did not, say so and leave it.

**HARD RULE: never delete or switch anything without an explicit green light.** Run the read-only checks, present the summary, then stop and wait. Use `git branch -D` only for a branch GitHub reports as merged, and only after the green light.

## Resolve targets (read-only)

1. **Default branch** `<DEF>`: `git symbolic-ref refs/remotes/origin/HEAD` without `refs/remotes/origin/`. Fall back to `main`.
2. **Primary worktree** `<MAIN>`: the first `worktree` entry of `git worktree list --porcelain`.
3. **Feature branch**: the one the operator named, else `<MAIN>`'s current branch when it is not `<DEF>`, else ask.

## Pre-flight (read-only, show it)

- `<MAIN>` is clean: `git -C <MAIN> status --short`. If dirty, stop.
- Classify by PR state first. A squash-merged branch is never an ancestor of `<DEF>`, so ancestry alone calls it unmerged. Run `gh pr list --head <branch> --state merged --json number,headRefOid`.
- **Merged** means a merged PR whose `headRefOid` equals `git -C <MAIN> rev-parse <branch>`. A local tip past the merged head carries unmerged work, so treat it as unmerged.
- A `gh` error counts as no merged PR, never as merged.
- No merged PR: check `git -C <MAIN> log --oneline <branch> --not <DEF>`. Empty means merged by ancestry. Not empty: warn that the branch looks unmerged and ask the operator to confirm, then still use the safe `-d`.

## Green light

Summarize the branch to delete, how it was classified (PR number, ancestry, or unmerged), which delete it gets (`-D` for a merged PR, `-d` otherwise), and that `<MAIN>` first switches to `<DEF>` if it is on that branch. Stop and ask for approval.

## Cleanup (only after approval)

1. If `<MAIN>` is on `<branch>`: `git -C <MAIN> switch <DEF>`, then `git -C <MAIN> pull --ff-only origin <DEF>`. If either aborts, stop and report.
2. Delete: `git -C <MAIN> branch -D <branch>` for a merged PR, else `git -C <MAIN> branch -d <branch>`. If `-d` refuses, stop and show the message. Never escalate to `-D` on your own.

## Report

The branch deleted locally, and `<MAIN>` on `<DEF>` at `git -C <MAIN> rev-parse --short HEAD`. Then run `clank gc --apply` for any merged worktrees and caches left behind.
