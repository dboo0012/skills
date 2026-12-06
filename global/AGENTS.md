# Operator machine

Loaded by every Claude Code and Antigravity (`agy`) session on this box. Source of truth: `global/AGENTS.md` in the skills hub. Edit it there, never through the `~/.claude/CLAUDE.md` or `~/.gemini/AGENTS.md` links.

## Box

- Ubuntu Linux, reached over SSH on Tailscale. No GUI. Long sessions run inside `herdr` or `tmux`.
- Repos live in `~/github/<repo>`. Feature worktrees are siblings: `~/github/<repo>-<slug>`.
- Background services are systemd user units (`systemctl --user`), never launchd. Docker is available.
- Disk: `clank gc --apply` runs daily and after a PR lands. It removes merged, clean, idle worktrees and their branches, and clears package caches over 1 GiB. Run it yourself when a task finishes. Log: `~/.local/state/clank/gc.log`.
- Node 24 with `pnpm`. Python 3 (use a `venv` per project).

## Credentials

- `~/.config/agent-secrets/env` holds `GH_TOKEN`, `GITHUB_TOKEN`, `CLOUDFLARE_API_TOKEN`, and `CLOUDFLARE_ACCOUNT_ID`. Shells load it, and `gh`, `git`, and `wrangler` read it on their own.
- Never print, copy, commit, or paste its values. Never ask the operator to paste a token into chat.

## GitHub

- GitHub only, through `gh`.
- Branches are `dboon/<kebab-words>`, one per worktree. Never commit on or push `main`, unless the repo's `AGENTS.md` says it ships to main (the skills hub does).
- PRs land by squash-merge, only on the operator's word.

## Cloudflare

- `wrangler` for Workers, Pages, D1, R2, and DNS on the operator's zones.
- Local first: `wrangler dev` and `wrangler d1 ... --local`.
- Ask before anything that changes production: `wrangler deploy` to a live route, `wrangler d1 migrations apply --remote`, `wrangler d1 execute --remote`, DNS edits, secret changes.

## Agents

- Skills come from the skills hub at `~/github/skills`. `/clank` is the router for rigorous work.
- Plans, specs, and handoff notes go in `~/dev-notes/<task-slug>/`, never in a repo.
- Project-specific skills, such as a verify skill and its feature map, live in that project's `.agents/skills/` and are committed there.
