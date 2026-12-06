---
name: worktree-promote
description: Move a finished feature worktree's branch into the primary worktree so the operator can run and test it, then remove the linked worktree. Gated on explicit approval. Never merges into the default branch. Use for /worktree-promote, or "promote this branch".
disable-model-invocation: true
---

# Worktree promote

Check a finished feature branch out in the **primary worktree**, then remove the now-redundant linked worktree. Works in any git repo. This is **principle-promote-to-the-main-worktree** as a procedure.

**This does not merge into the default branch.** That ref stays where it is. Landing goes through a GitHub PR squash-merge, a separate step.

**HARD RULE: never switch or remove anything without an explicit green light.** Run the read-only pre-flight, present the summary, then stop and wait for the operator to confirm in their own words. Never stash, push, commit, delete the feature branch, touch the default branch, or use `--force`.

## Resolve targets (read-only)

1. **Default branch** `<DEF>`: `git symbolic-ref refs/remotes/origin/HEAD` without `refs/remotes/origin/`. Fall back to `main`.
2. **Feature branch and its worktree**: the branch the operator named. With none, use this session's worktree if `git rev-parse --absolute-git-dir` contains `/worktrees/`, and its checked-out branch. Otherwise ask. Read the worktree's path from `git worktree list --porcelain`, never from a naming convention.
3. **Primary worktree** `<MAIN>`: the first `worktree` entry of `git worktree list --porcelain`. Do not assume it is on the default branch.
4. Confirm the branch and its linked worktree exist. If not, stop and report.

## Pre-flight (read-only, show all of it)

- **Commits the branch carries:** `git -C <MAIN> log --oneline <DEF>..<branch>`.
- **Linked worktree is clean:** `git -C <linked> status --short`. If dirty, stop. Removing it would lose work.
- **Primary worktree is clean:** `git -C <MAIN> status --short`, and its current branch. If dirty, stop.
- Whether `<branch>` has diverged from `origin/<DEF>`.

## Green light

One screen: the branch and its commits, that `<MAIN>` switches onto it, that the linked worktree is removed, that `<DEF>` is untouched, and any warnings. Then stop and ask for explicit approval.

## Promote (only after approval)

Release the linked worktree before checking its branch out elsewhere:

1. If this session stands inside the linked worktree, leave it first. In Claude Code, `ExitWorktree` with `action: "keep"`. Never `remove`, which deletes the branch being promoted. Elsewhere, run the next commands with `git -C <MAIN>`.
2. `git -C <MAIN> worktree remove <linked>`. It refuses on a dirty worktree. If it aborts, stop and report.
3. `git -C <MAIN> switch <branch>`. If it aborts, stop, show the exact error, and leave everything as is.

## Report

`<MAIN>` is on `<branch>` at `git -C <MAIN> rev-parse --short HEAD`, and `<DEF>` is unchanged. If the branch diverged from `origin/<DEF>`, offer, but do not run, a rebase. Run **branch-cleanup** after the PR merges.
