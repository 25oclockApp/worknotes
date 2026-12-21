# Contributing to worknotes

Thank you for your interest in contributing to this project!

## Code Owners

Code owners review all pull requests. See [`.github/CODEOWNERS`](.github/CODEOWNERS).

- @25oclockApp/maintainers (the 25 O'clock team)

## Pull Request Process

1. **Fork the repository** (if you are an external contributor).
2. **Create a branch** from `main`:
   ```bash
   git checkout -b feat/your-change
   ```
3. **Make your changes.** Commit with [Conventional Commits](https://www.conventionalcommits.org/):
   `type(scope): summary`, for example `feat(skill): add refresh history mode`.
4. **Check the plugin:**
   ```bash
   claude plugin validate .
   ```
5. **Push your branch:**
   ```bash
   git push origin feat/your-change
   ```
6. **Open a pull request** against `main`.
7. **Wait for review** from the code owners.
8. **Address feedback** if changes are requested.
9. **Merge** once approved (at least 1 approval from a code owner).

## Branch Protection

The `main` branch is protected:

- Pull requests are required before merging.
- At least 1 approval from a code owner is required.
- Force pushes are not allowed.
- Deletions are not allowed.

## Code Style

- Write in simple English: short sentences, common words.
- Keep `skills/wn/SKILL.md` small. It loads into context every time the skill runs.
- Never put secrets in the skill, the README or the examples.
- Keep the plugin local: no network calls, no hooks, no background service.

## Testing

1. Run `claude plugin validate .` and make sure it passes.
2. Try your change in a real session:

   ```bash
   claude --plugin-dir .
   ```

   Then run `/worknotes:wn`.

## Automatic checks

Every pull request runs these checks (`.github/workflows/ci.yml`). Fix any red check before review.

- **Validate plugin:** `claude plugin validate .`
- **Repo checks:** manifests are valid JSON, `SKILL.md` stays under 160 lines, no secrets in files.
- **Markdown lint:** run `npx markdownlint-cli2 "**/*.md"` to check locally.
- **PR title:** must be a Conventional Commit, for example `fix(skill): handle empty INDEX`.

## Questions?

Open an issue or ask the code owners.
