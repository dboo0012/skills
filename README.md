# skills

Every skill I use with coding agents, in one repo, for **Claude Code** and **Antigravity CLI** (`agy`). Each skill lives here once and is symlinked into both runtimes, so there is no second copy to drift. A skill runs on whatever model the session uses: Claude in Claude Code, Gemini in `agy`.

Adapted from [pstack](https://github.com/cursor/plugins/tree/main/pstack) by Lauren Tan (MIT), with my own delivery rules and tooling on top.

## install

```bash
git clone https://github.com/dboo0012/skills ~/github/skills && ~/github/skills/install.sh
```

That links:

- every skill into `~/.claude/skills/<name>`, `~/.agents/skills/<name>`, and `~/.gemini/config/skills/<name>` (symlinks)
- `global/AGENTS.md` into `~/.claude/CLAUDE.md` and `~/.gemini/AGENTS.md`
- `bin/clank` onto your PATH as `clank`, and `skills-sync` as a shortcut for `clank link`

Edits to a skill take effect at once in both runtimes. Run `skills-sync` only after adding or removing one.

## use

Type `/clank` before anything that needs rigor:

```
/clank the stop list jumps when the realtime feed reconnects. repro first, then fix and prove it.
/clank add a D1-backed favourites table and an endpoint to read it.
/clank i'm going to bed. land the PR stack once each one is verified.
```

It matches the task to a playbook, copies the playbook's steps into a todo list word for word, cites the principles that shaped each decision, and delivers through a `dboon/<slug>` worktree and a squashed GitHub PR. Playbooks live in [`skills/clank/playbooks/`](./skills/clank/playbooks/).

Other skills fire on their own or by name: `/how`, `/why`, `/teach`, `/review`, `/interrogate`, `/arena`, `/unslop`, `/worktree-feat <slug>`.

## layout

```
skills/<name>/SKILL.md     one folder per skill, plus its scripts and references
skills/clank/              the router: playbooks/, roles/, references/runtimes.md
global/AGENTS.md           instructions every session on this machine loads
registry.toml              every skill with a layer and a category; profiles pick categories
vendor.toml                upstream sources this hub adapted, pinned
bin/clank                  link, doctor, new, index, list
```

Project-specific skills never live here. A project's verify skill and its feature map go in that project's `.agents/skills/verify-<app>/`, committed with its code (see [`create-verification-skill`](./skills/create-verification-skill/SKILL.md)).

## maintain

```bash
clank new my-skill --category craft     # scaffold + register
clank doctor                            # citations, layers, links, banned words, budget
clank index                             # refresh the table below
clank link --profile lean               # link a smaller set on a lighter machine
clank gc                                # preview disk cleanup; --apply runs it (a daily timer does this)
```

`clank doctor` fails on a missing citation, a layer that disagrees with its frontmatter, a broken link, a hard-coded model, a Cursor-only or runtime-specific tool name outside `runtimes.md`, a work-project name, or a token-shaped secret. This repo is public.

## skills

<!-- skills:start -->
**Router**

| skill | use it when |
| --- | --- |
| [`clank`](./skills/clank/SKILL.md) | dboon's agent style for concise, detailed responses, deliberate subagents, unslopped prose, simple code, and verified work delivered as a... |

**Principles (cited by playbooks, hidden until cited)**

| skill | use it when |
| --- | --- |
| [`principle-attack-the-premise`](./skills/principle-attack-the-premise/SKILL.md) | Apply when two or more fixes that share one premise have failed the same gate. Write the premise down and test it directly before you wri... |
| [`principle-boundary-discipline`](./skills/principle-boundary-discipline/SKILL.md) | Apply when wiring validation, error handling, or framework adapters. Concentrate guards at system boundaries (CLI, config, network, exter... |
| [`principle-build-the-lever`](./skills/principle-build-the-lever/SKILL.md) | Apply to any non-trivial work, not just bulk work: edits, migrations, analyses, checks. Build the tool that does it or proves it (codemod... |
| [`principle-code-speaks-for-itself`](./skills/principle-code-speaks-for-itself/SKILL.md) | Apply whenever you write or edit code. Never add a comment that explains the code or your work on it. Say it with names, types, smaller f... |
| [`principle-delegate-implementation-review-stays-here`](./skills/principle-delegate-implementation-review-stays-here/SKILL.md) | Apply when handing work to a subagent. Implementation delegates; design, review, verification, and git mutations stay with the lead. |
| [`principle-encode-lessons-in-structure`](./skills/principle-encode-lessons-in-structure/SKILL.md) | Apply when you catch yourself writing the same instruction a second time, or notice a recurring correction. Encode the rule as a lint, me... |
| [`principle-exhaust-the-design-space`](./skills/principle-exhaust-the-design-space/SKILL.md) | Apply when facing a novel UI interaction or architectural decision with no precedent in the codebase. Build 2-3 competing prototypes and... |
| [`principle-experience-first`](./skills/principle-experience-first/SKILL.md) | Apply when product, UX, or feature-scope tradeoffs come up. Choose user delight over implementation convenience; ship fewer polished feat... |
| [`principle-explain-the-number`](./skills/principle-explain-the-number/SKILL.md) | Apply before you measure, and before you trust, report, or act on a number you measured: a speedup, a regression, a throughput, a latency... |
| [`principle-feature-branch-isolation`](./skills/principle-feature-branch-isolation/SKILL.md) | Apply before starting any change. Work happens on dboon/<kebab-words> in its own worktree, never on main, never in the primary worktree. |
| [`principle-finish-or-report`](./skills/principle-finish-or-report/SKILL.md) | Apply at the end of any run. Never deliver a partial silently. Either the whole thing is done, or say precisely what is left and why. |
| [`principle-fix-root-causes`](./skills/principle-fix-root-causes/SKILL.md) | Apply when debugging. Trace each symptom back to the first place the system went wrong and fix it there. A guard is a fix only when the s... |
| [`principle-foundational-thinking`](./skills/principle-foundational-thinking/SKILL.md) | Apply before writing logic: choosing core types and data structures, sequencing scaffold-vs-feature work, asking what concurrent actors s... |
| [`principle-guard-the-context-window`](./skills/principle-guard-the-context-window/SKILL.md) | Apply when context is filling up: large outputs, long files, repeated reads, fan-out planning. Route bulk to subagents; keep summaries in... |
| [`principle-laziness-protocol`](./skills/principle-laziness-protocol/SKILL.md) | Apply when refactoring, evaluating diff size, or tempted to add abstractions, layers, or signal threading. Bias toward deletion and the s... |
| [`principle-make-operations-idempotent`](./skills/principle-make-operations-idempotent/SKILL.md) | Apply when designing commands, lifecycle steps, or processing loops that run amid crashes, restarts, and retries. Converge to the same en... |
| [`principle-migrate-callers-then-delete-legacy-apis`](./skills/principle-migrate-callers-then-delete-legacy-apis/SKILL.md) | Apply when introducing a new internal API while old callers still exist. Migrate callers and delete the old API in the same wave instead... |
| [`principle-minimize-reader-load`](./skills/principle-minimize-reader-load/SKILL.md) | Apply when reviewing or shaping code that's hard to trace. Count layers between question and answer, and hidden state in the reader's hea... |
| [`principle-model-the-domain`](./skills/principle-model-the-domain/SKILL.md) | Apply when writing stateful logic, or when code branches a lot or repeats a shape assumption across files. |
| [`principle-never-block-on-the-human`](./skills/principle-never-block-on-the-human/SKILL.md) | Apply when tempted to ask 'should I do X?' on reversible work. |
| [`principle-one-commit-lands`](./skills/principle-one-commit-lands/SKILL.md) | Apply when delivering a branch. Exactly one commit reaches main, produced by squash at PR merge. Commit freely while implementing; never... |
| [`principle-outcome-oriented-execution`](./skills/principle-outcome-oriented-execution/SKILL.md) | Apply during planned rewrites and migrations with explicit phase boundaries. Converge on the target architecture; don't preserve smooth i... |
| [`principle-planning-docs-live-outside-the-repo`](./skills/principle-planning-docs-live-outside-the-repo/SKILL.md) | Apply when writing a spec, plan, design doc, research note, or handoff prompt. They live in the dev-notes folder for the task, never in t... |
| [`principle-promote-to-the-main-worktree`](./skills/principle-promote-to-the-main-worktree/SKILL.md) | Apply after rebasing a finished feature. Check the branch out in the main worktree so the local dev stack runs it and the operator can te... |
| [`principle-prove-it-works`](./skills/principle-prove-it-works/SKILL.md) | Apply after completing a task, before declaring done. Verify against the real artifact (run the feature, read the actual value, inspect t... |
| [`principle-rebase-pr-squash`](./skills/principle-rebase-pr-squash/SKILL.md) | Apply to every branch delivery. Rebase onto current origin/main, push the branch only, land through the GitHub PR squashed. Never merge l... |
| [`principle-redesign-from-first-principles`](./skills/principle-redesign-from-first-principles/SKILL.md) | Apply when integrating a new requirement into an existing design. |
| [`principle-scope-checks-to-the-change`](./skills/principle-scope-checks-to-the-change/SKILL.md) | Apply before any typecheck, test run, lint, or build. Run only the checks that cover what you changed. Whole-repo gates run only when the... |
| [`principle-separate-before-serializing-shared-state`](./skills/principle-separate-before-serializing-shared-state/SKILL.md) | Apply when concurrent actors might write to the same file, branch, key, or state object. Eliminate the sharing first; serialize structura... |
| [`principle-sequence-verifiable-units`](./skills/principle-sequence-verifiable-units/SKILL.md) | Apply to multi-step work (sweeps, migrations, runs of similar edits) and to how you stack commits and PRs. Break work into small units th... |
| [`principle-subtract-before-you-add`](./skills/principle-subtract-before-you-add/SKILL.md) | Apply when sequencing an addition, refactor, or rewrite. Remove dead code, redundant validators, and stub references first, then build on... |
| [`principle-test-behavior-not-implementation`](./skills/principle-test-behavior-not-implementation/SKILL.md) | Apply when you write, change, or keep a test. Assert what the code's users can observe, so that the test fails when that behavior breaks... |
| [`principle-todo-discipline`](./skills/principle-todo-discipline/SKILL.md) | Apply to any multi-step task. A step you skip stays in the list with a stated reason. Silent omission is not allowed. |
| [`principle-type-system-discipline`](./skills/principle-type-system-discipline/SKILL.md) | Apply when designing types, reviewing a function signature, or writing code in any statically-typed language. Make illegal states unrepre... |

**Design, testing, review, and verification**

| skill | use it when |
| --- | --- |
| [`agent-browser`](./skills/agent-browser/SKILL.md) | Core agent-browser usage guide. Read this before running any agent-browser commands. Covers the snapshot-and-ref workflow, navigating pag... |
| [`architect`](./skills/architect/SKILL.md) | Sketch types, signatures, and module structure before code, then stay in the loop while implementation fills in. Use for /architect, 'arc... |
| [`arena`](./skills/arena/SKILL.md) | Spawn N parallel candidates at the same task, pick a base, graft the strongest parts of the losers into it. Use for /arena, 'arena this',... |
| [`benchmark-checklist`](./skills/benchmark-checklist/SKILL.md) | Vet a perf measurement (limiter, tuning, limits, errors, repeatability, relevance, and whether the work happened) before you report or ac... |
| [`blast-radius`](./skills/blast-radius/SKILL.md) | Find what a change could break somewhere else before it ships, beyond the diff, and prove the one fact it's safe because of by running re... |
| [`correct`](./skills/correct/SKILL.md) | Find the mistakes agents keep repeating in this repo and make each one impossible. Try architecture first, then types, then a lint whose... |
| [`create-formal-verification-skill`](./skills/create-formal-verification-skill/SKILL.md) | Generate a project-local skill that formally verifies the code where a bug costs the most and tests reach the least, in any language, wit... |
| [`create-verification-skill`](./skills/create-verification-skill/SKILL.md) | Generate a project-local verification skill that drives your app the way a user does — any language, framework, or platform. Use for /cre... |
| [`figure-it-out`](./skills/figure-it-out/SKILL.md) | Design an auditable playbook when no narrower one fits: a large migration, an ambitious multi-part change, or work a human reviews after... |
| [`frontend-design`](./skills/frontend-design/SKILL.md) | Guidance for distinctive, intentional visual design when building new UI or reshaping an existing one. Helps with aesthetic direction, ty... |
| [`gemini-frontend-design`](./skills/gemini-frontend-design/SKILL.md) | Design and build polished websites and web apps tailored to the brief. Use when creating or redesigning web interfaces, covering layout,... |
| [`interrogate`](./skills/interrogate/SKILL.md) | Use for \"interrogate\", \"adversarial review\", \"challenge this\", \"stress test this code\", \"find blind spots\", or \"tear this apar... |
| [`maintain-formal-verification-skill`](./skills/maintain-formal-verification-skill/SKILL.md) | Bring a project's formal verification back in line with the code after the code changes: find the commits that touched verified code, upd... |
| [`maintain-verification-skill`](./skills/maintain-verification-skill/SKILL.md) | Periodic pass that keeps a project's verification skill and feature map honest: parallel source readers per feature, one live session dri... |
| [`no-comments`](./skills/no-comments/SKILL.md) | Spawn Comment Sicko, fix accepted findings, and offer encodings for claimed constraints. |
| [`no-prose`](./skills/no-prose/SKILL.md) | Audit unstructured agent-facing prose, replace enforceable rules with code, types, lints, and tests, and prune remaining text by blinded... |
| [`review`](./skills/review/SKILL.md) | Review a diff from the code, with findings sorted into act-on, consider, noted, and dismissed. Use for reviewing a branch or PR, dead-cod... |
| [`show-me-your-work`](./skills/show-me-your-work/SKILL.md) | Keep a reviewable decision trail for long-running or unattended work: a TSV log with one row per decision (what, why, evidence, result).... |
| [`swarm`](./skills/swarm/SKILL.md) | Fan out N parallel workers, drain them, and return one report. Use for /swarm, 'swarm this', or parallel coverage, races, gauntlets, and... |
| [`tdd`](./skills/tdd/SKILL.md) | Use only when the user explicitly asks for TDD, a failing test, or a regression test, OR when the bug has an obvious cheap local test tar... |

**Understanding, recall, and prompting**

| skill | use it when |
| --- | --- |
| [`automate-me`](./skills/automate-me/SKILL.md) | Use for \"automate me\", \"create/update/refresh my -mode skill\", \"turn/capture my preferences or working style into a skill\", or want... |
| [`bro`](./skills/bro/SKILL.md) | Restate the last message in plain human language, with no jargon. |
| [`how`](./skills/how/SKILL.md) | Use for \"how does X work\", code walkthroughs before changing something, and placement / ownership / layering questions (\"where should... |
| [`in-your-own-words`](./skills/in-your-own-words/SKILL.md) | Restate in your own words what you think the user's goals are and what problem they're trying to solve. Use for /in-your-own-words. |
| [`ketchup`](./skills/ketchup/SKILL.md) | Catch the user up on what changed in this chat since their last message, in plain words and small visuals. List every item waiting on the... |
| [`recall`](./skills/recall/SKILL.md) | Reconstruct your recent working context from your own chat history, live state, and the shared record (user reports, prior fixes, inciden... |
| [`reflect`](./skills/reflect/SKILL.md) | Mine the active transcript for durable learnings and route each to a concrete edit on an existing skill. Use when the user says reflect. |
| [`reframe`](./skills/reframe/SKILL.md) | Teach the expert words for what the operator is building, borrow words from neighboring fields that solved the same problem, then rewrite... |
| [`sharpen`](./skills/sharpen/SKILL.md) | Make a task deeper, not bigger, then rewrite the prompt. Use for /sharpen. |
| [`teach`](./skills/teach/SKILL.md) | Explain a body of work plainly so a person actually understands it. Runs the `how` and `why` skills and weaves what they find into one cl... |
| [`why`](./skills/why/SKILL.md) | Use for 'why does X work this way', 'why we picked Y', design rationale, regressions, postmortems, or data-backed thresholds. Returns a c... |

**Writing and output shape**

| skill | use it when |
| --- | --- |
| [`adhd`](./skills/adhd/SKILL.md) | Shape output for a reader with ADHD: lead with the next action, number multi-step work, restate state across turns, suppress tangents, gi... |
| [`technical-writing`](./skills/technical-writing/SKILL.md) | Layered technical-writing standard: Diátaxis structure, Google developer style sentences, STE instruction rules, Global English syntax. U... |
| [`unslop`](./skills/unslop/SKILL.md) | Cut AI tells from any writing. |

**Git, worktrees, and delivery**

| skill | use it when |
| --- | --- |
| [`branch-cleanup`](./skills/branch-cleanup/SKILL.md) | After a feature branch's PR has merged, delete the local branch and switch the primary worktree back to the default branch. Gated on expl... |
| [`commit`](./skills/commit/SKILL.md) | Commit the currently staged git changes only. Use when the user invokes /commit, asks to commit staged changes, or requests a concise com... |
| [`git`](./skills/git/SKILL.md) | >- Version-control workflow: commits, staging, rebasing, branching, minimal diffs, and commit messages. |
| [`worktree-feat`](./skills/worktree-feat/SKILL.md) | Create an isolated worktree on a fresh dboon/<slug> feature branch off the latest default branch, in any repo, with dependencies installe... |
| [`worktree-promote`](./skills/worktree-promote/SKILL.md) | Move a finished feature worktree's branch into the primary worktree so the operator can run and test it, then remove the linked worktree.... |

**Language guidance**

| skill | use it when |
| --- | --- |
| [`typescript-best-practices`](./skills/typescript-best-practices/SKILL.md) | TypeScript best practices. Use when reading or editing any .ts or .tsx file. |
<!-- skills:end -->
