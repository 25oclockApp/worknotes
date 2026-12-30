# worknotes

A Claude Code plugin. It keeps local Markdown notes per work item.

## Layout

- `plugins/worknotes/`: the plugin folder. Users install only this folder, and the directory checks only this folder.
- `plugins/worknotes/.claude-plugin/plugin.json`: plugin manifest and settings (`userConfig`).
- `.claude-plugin/marketplace.json`: makes this repo a marketplace.
- `plugins/worknotes/skills/wn/SKILL.md`: the `/worknotes:wn` skill (list, find, load, save, refresh history).
- `plugins/worknotes/README.md`: install, use, settings, privacy. The directory shows it on the listing.
- `README.md`: short GitHub front page.

## Commands

- Validate: `claude plugin validate .` and `claude plugin validate --profile directory plugins/worknotes`
- Try it: `claude --plugin-dir plugins/worknotes`, then run `/worknotes:wn`.

## Rules

- Commits use Conventional Commits: `type(scope): summary`.
- Work on a branch. Open a PR against `main`. Never push to `main`.
- Write in simple English: short sentences, common words.
- Keep the skill small. It costs tokens every time it runs.
- Keep it local: no network calls, no hooks, no background service.
- The skill must never save secrets (tokens, passwords, keys, certs, kubeconfigs).
- When you change a command or setting in `SKILL.md`, update `plugins/worknotes/README.md` too.
- Directory rules for the plugin folder: no inline shell (`!` lines) in the skill,
  `allowed-tools` only `Read, Grep, Glob, LS`, no environment variables, and only
  Markdown, JSON, YAML and image files. Keep dev files outside `plugins/worknotes/`.
