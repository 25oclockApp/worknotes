# Security Policy

## Report a problem

**Do not open a public issue for a security problem.**

1. Go to the **Security** tab of this repository.
2. Click **Report a vulnerability**.
3. Say what you found, how to repeat it, and what the impact is.

This sends a private report to the maintainers. We will answer, work on a fix,
and tell you when it is released.

## What counts

`worknotes` is local only. It makes no network calls. Reports we care about:

- The skill saves secrets (tokens, passwords, keys, certificates, kubeconfigs).
- The skill reads or writes files outside the notes folder.
- A command in the skill runs more than it should.
- The plugin files or docs make a harmful change possible.

## Supported versions

We fix security problems in the latest release only.

## If you find a secret in this repository

Tell us privately, as above. Revoke the secret at once. Deleting a commit is not enough.
