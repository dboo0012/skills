### Authoring or modifying a skill

**You own the skill's voice.**

Shared skills live in the skills hub, normally `~/github/skills` (resolve it with `dirname "$(dirname "$(readlink -f ~/.agents/skills/clank)")"`). A skill that only one project needs, such as its verify skill, lives in that project at `<repo>/.agents/skills/<name>/` and is committed there.

1. Scaffold with `bin/clank new <name> --layer <layer> --category <category>` from the hub root. It writes `skills/<name>/SKILL.md` and the `registry.toml` entry. A project skill skips this step.
2. Write it tool-neutral. Name generic actions ("spawn a subagent", "ask the operator") and let `../clank/references/runtimes.md` map them. Never name a model.
3. Run `bin/clank doctor`. It checks frontmatter, layers, citations, playbook links, roles, banned words, and the description budget. Fix every failure.
4. Test cases if structural. Skip if subjective.
5. Run `bin/clank index && bin/clank link`, then commit on `main` and push. The hub ships to main without a PR, per its `AGENTS.md`. A project skill goes through that project's own delivery.

When in doubt, delete. Keep only prose that changes a decision. Tell it to do the thing and skip the reason. Explain only when the rule is confusing without one. Match tone to scope. Point at structural sources (types, READMEs, config) per the **encode-lessons-in-structure** principle skill. Delegate to other skills by path. Don't restate. A workflow you keep hitting but isn't captured → propose a new skill.

**Reply:** summary of the skill, key design decisions, validation notes.
