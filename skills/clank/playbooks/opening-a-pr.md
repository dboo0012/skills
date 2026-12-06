### Opening a PR

Invoked at the end of every other playbook.

Work from the task's `dboon/<kebab-words>` worktree off `origin/main`, and keep unrelated work out of it (**principle-feature-branch-isolation**). Commit freely while you work. Never squash locally, because the PR squash makes main's one commit (**principle-one-commit-lands**). Run the **no-comments** skill over the diff before the last commit.

1. Rebase onto current `origin/main` and resolve every conflict in the worktree.
2. Promote the branch to the main worktree so the operator can run it (**principle-promote-to-the-main-worktree**). Skip with a reason when the main worktree is dirty, and say so.
3. Push the branch only, never main: `git push -u origin dboon/<kebab-words>`.
4. Open the PR ready, never draft: `gh pr create --base main --title "<title>" --body-file <file>`.

Title: `type(scope): subject`, naming a real symbol when one carries the change. Body: a one-minute briefing under 40 lines with these `##` headings in order, dropping empty ones: `## Why`, `## What changed`, `## Scope`, `## Tradeoffs` (only rejected alternatives a reviewer would otherwise ask about), `## Blast Radius`, `## Verification`. The body becomes the squash commit's message, so no tool attribution, co-author trailers, or sign-offs.

Stack follow-ups by base branch. Opening a PR does not start a babysit and does not merge.

**Reply:** the PR link, read back with `gh pr view <pr> --json url,state,isDraft,baseRefName`.
