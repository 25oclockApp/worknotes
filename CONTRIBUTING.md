# Contributing to worknotes

Thank you for your interest in contributing! This is an open source project
by [25 O'clock](https://github.com/25oclockApp). Everyone is welcome to help.

## Ways to help

- **Report a bug.** Open an issue. Say what you did, what you expected, and what happened.
- **Suggest a feature.** Open an issue first, before you write code. We keep the plugin small on purpose.
- **Send a pull request.** Fixes, docs and small improvements are welcome.

## Code Owners

The `@25oclockApp/maintainers` team owns this repository and reviews all pull
requests. See [`.github/CODEOWNERS`](.github/CODEOWNERS).

## Pull Request Process

1. **Fork the repository.** Clone your fork.
2. **Create a branch** from `main`:
   ```bash
   git checkout -b feat/your-change
   ```
3. **Make your changes.** Keep each pull request small and about one thing.
4. **Commit** with [Conventional Commits](https://www.conventionalcommits.org/):
   `type(scope): summary`, for example `feat(skill): add refresh history mode`.
5. **Check the plugin:**
   ```bash
   claude plugin validate . && claude plugin validate --profile directory plugins/worknotes
   ```
6. **Push to your fork:**
   ```bash
   git push origin feat/your-change
   ```
7. **Open a pull request** against `main`. Say what changed and why.
8. **Wait for review** from the maintainers. Reply to feedback and push fixes.
9. **Merge** happens once a maintainer approves. You can't approve your own pull request.

## Branch Protection

The `main` branch is protected:

- Pull requests are required before merging.
- At least 1 approval from a code owner is required.
- Force pushes are not allowed.
- Deletions are not allowed.

## Code Style

- Write in simple English: short sentences, common words.
- Keep `plugins/worknotes/skills/wn/SKILL.md` small. It loads into context every time the skill runs.
- Keep the plugin local: no network calls, no hooks, no background service.
- When you change a command or setting in `SKILL.md`, update `plugins/worknotes/README.md` too.

## Privacy and secrets

This repository is public. Everything you push can be read by anyone.

- Never commit secrets: tokens, passwords, API keys, certificates, kubeconfigs.
- Never commit real notes, hostnames, IPs or ticket data from your own work. Use fake examples such as `api.example.com`.
- If you commit a secret by mistake, tell the maintainers at once and revoke it. Deleting the commit is not enough.

## Testing

1. Run `claude plugin validate . && claude plugin validate --profile directory plugins/worknotes` and make sure it passes.
2. Try your change in a real session:

   ```bash
   claude --plugin-dir plugins/worknotes
   ```

   Then run `/worknotes:wn`.

## Automatic checks

Every pull request runs these checks (`.github/workflows/ci.yml`). Fix any red check before review.

- **Validate plugin:** `claude plugin validate . && claude plugin validate --profile directory plugins/worknotes`
- **Repo checks:** manifests are valid JSON, `SKILL.md` stays under 160 lines, no secrets in files.
- **Markdown lint:** run `npx markdownlint-cli2 "**/*.md"` to check locally.
- **PR title:** must be a Conventional Commit, for example `fix(skill): handle empty INDEX`.

## License

By contributing, you agree that your work is licensed under the [MIT License](LICENSE).

## Questions?

Open an issue. A maintainer will answer.
