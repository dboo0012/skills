# Working in the skills hub

This repo is the skills hub every agent on the operator's machines loads from. It is public.

- Add or change a skill with the **Authoring a skill** playbook in `skills/clank/playbooks/authoring-a-skill.md`.
- Scaffold with `bin/clank new <name> --category <c>`. Never hand-create a folder without a `registry.toml` entry.
- Before every commit: `bin/clank index && bin/clank doctor`. Doctor must pass.
- Write tool-neutral skills. Name the action, and map it in `skills/clank/references/runtimes.md`. Never name a model.
- Never add project-specific skills, feature maps, credentials, or private project details here.
- **This repo ships to main.** No branch, no PR: run `bin/clank index && bin/clank doctor`, commit on `main`, and push `main`. Pull first (`git pull --ff-only`), never force-push.
