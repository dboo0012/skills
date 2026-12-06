---
name: worktree-feat
description: Create an isolated worktree on a fresh dboon/<slug> feature branch off the latest default branch, in any repo, with dependencies installed. Use for /worktree-feat <slug>, "start a feature branch", or "new worktree for X".
disable-model-invocation: true
---

# Worktree feat

Set up an isolated worktree for new feature work in the current repository. The current worktree may hold another session's uncommitted work. **Do not touch it, do not stash, do not switch its branch.**

## Inputs

- Feature slug: the kebab-case slug the operator gave (e.g. `stop-search-filters`). If none, ask for one before doing anything.
- Branch: `dboon/<slug>`.

## Resolve the repo (read-only)

Read these from git. Never assume a repo name, a default branch, or a package manager.

- **Primary worktree** `<PRIMARY>`: the first `worktree` line of `git worktree list --porcelain`.
- **Repo name** `<REPO>`: the basename of `<PRIMARY>`.
- **Default branch** `<DEF>`: `git symbolic-ref --short refs/remotes/origin/HEAD` without the `origin/` prefix. If unset, use `main` and say so.
- **Worktree path** `<WT>`: `<parent of PRIMARY>/<REPO>-<slug>`, a sibling of the primary worktree.

## Steps

1. **Validate names.** Reject a slug with spaces or characters unsafe for a path or branch. Stop and report if `git rev-parse --verify dboon/<slug>` succeeds or `<WT>` exists.
2. **Fetch without disturbing the current tree:** `git fetch origin <DEF>`. Never `pull`.
3. **Create the worktree and branch:**
   ```
   git worktree add <WT> -b dboon/<slug> origin/<DEF>
   git -C <WT> branch --unset-upstream
   ```
   Unsetting the upstream means a bare `git push` from the branch can never land on `<DEF>`.
4. **Install dependencies.** Pick the installer from the lockfile at `<WT>`'s root, first match wins:

   | Lockfile | Command |
   |---|---|
   | `pnpm-lock.yaml` | `pnpm --dir <WT> install --frozen-lockfile` |
   | `bun.lock` or `bun.lockb` | `bun install --cwd <WT>` |
   | `yarn.lock` | `yarn --cwd <WT> install` |
   | `package-lock.json` | `npm --prefix <WT> ci` |
   | `uv.lock` | `uv sync --directory <WT>` |
   | none of these | skip, and say "no dependencies to install" |

5. **Copy untracked local config the app needs to run**, such as `.dev.vars` or `.env.local`, only when it exists in `<PRIMARY>` and is gitignored. Never print its contents.
6. **Report** `<WT>`, the branch, `<DEF>`, and the base commit (`git -C <WT> rev-parse --short HEAD`). Tell the operator to start the feature in a new Claude Code or `agy` session there: `cd <WT>`.
