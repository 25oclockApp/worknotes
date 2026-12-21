# worknotes

A Claude Code plugin. It keeps local Markdown notes per work item.

## Layout

- `.claude-plugin/plugin.json`: plugin manifest.
- `.claude-plugin/marketplace.json`: makes this repo a marketplace.
- `skills/wn/SKILL.md`: the `/worknotes:wn` skill (list, find, load, save, refresh history).
- `README.md`: install, use, settings, privacy.

## Commands

- Validate: `claude plugin validate .`
- Try it: `claude --plugin-dir .`, then run `/worknotes:wn`.

## Rules

- Commits use Conventional Commits: `type(scope): summary`.
- Work on a branch. Open a PR against `main`. Never push to `main`.
- Write in simple English: short sentences, common words.
- Keep the skill small. It costs tokens every time it runs.
- Keep it local: no network calls, no hooks, no background service.
- The skill must never save secrets (tokens, passwords, keys, certs, kubeconfigs).
- When you change a command or setting in `SKILL.md`, update `README.md` too.
- Pin every GitHub Action to a full commit SHA with a version comment. Updates come only as Dependabot PRs. Never auto-merge them.
