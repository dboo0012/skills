# Runtimes

Every skill in this hub runs in Claude Code and in Antigravity (`agy`). Skills name a generic action. Map it here. If an action has no row for your harness, do the closest thing it offers and say so in one line.

## Tools

| Action | Claude Code | Antigravity (`agy`) |
| --- | --- | --- |
| Spawn a subagent | `Agent`, `subagent_type: "general-purpose"` | `invoke_subagent`, type `self` |
| Read-only subagent | `Agent`, `subagent_type: "Explore"`. The brief also says "do not edit files". Check `git status` after. | `invoke_subagent` with a brief that says "do not edit files". Check `git status` after. |
| Subagent in its own worktree | `Agent` with `isolation: "worktree"` | `invoke_subagent` with `Workspace: branch` |
| Run subagents in parallel | Several `Agent` calls in one message. They run in the background and notify you. | Several `invoke_subagent` calls. They run in the background. Watch them with `/agents`. |
| Follow up with a running subagent | `SendMessage` | `send_message` |
| Ask the operator a multiple-choice question | `AskUserQuestion`. Absent in `-p` mode, so ask in plain text. | `ask_question` |
| Todo list | `TodoWrite` or the task tools the session offers | `update_steps` (12 items at most, so group steps when a playbook is longer) |
| Run another skill | Its `/name`, or `Read` `../<name>/SKILL.md` from the calling skill and follow it | Its `/name`, or read `../<name>/SKILL.md` and follow it |
| Wait for an event (CI, a merge, a ref) | `Monitor` on a watcher command, `ScheduleWakeup`, or `/loop` | A watcher command run as a background task (`/tasks`), re-checked at the step's natural interval |
| Search code | `Grep`, `Glob`, or `rg` in `Bash` | `rg` through `run_command` |

## Paths

| What | Claude Code | `agy` |
| --- | --- | --- |
| Global skills | `~/.claude/skills/<name>/` (symlinks into this hub) | `~/.agents/skills/<name>/` (this hub's `skills/`) |
| Project skills | `<repo>/.claude/skills/`, a symlink to `<repo>/.agents/skills/` | `<repo>/.agents/skills/` |
| Global instructions | `~/.claude/CLAUDE.md` (links to this hub's `global/AGENTS.md`) | `~/.gemini/AGENTS.md` (same file) |
| Project instructions | `CLAUDE.md`, which holds `@AGENTS.md` | `AGENTS.md` |
| Transcripts of past sessions | `~/.claude/projects/<slug>/<session>.jsonl`. `<slug>` is the workspace path with each `/` and `.` changed to `-`. The newest file in that folder is the current session. | `agy conversations list`. Resume one with `agy -r <id>`. |

Read only the current workspace's transcripts. Never glob across every project. That reads private chats from unrelated work.

## Not available

The skills were adapted from a Cursor plugin. Cursor Automations, Bugbot setup, cloud agents, and a built-in PR tool do not exist here. Use `gh` for every PR operation. A step that needs one of the others gets one line in your reply, `Skipped: <step>. <reason>.`, then go on.
