#!/usr/bin/env bash
# Small check for common secret shapes in tracked files.
set -euo pipefail

pattern='(ghp_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{30,}|AKIA[0-9A-Z]{16}|sk-ant-[A-Za-z0-9_-]{20,}|xox[abprs]-[A-Za-z0-9-]{10,}|-----BEGIN [A-Z ]*PRIVATE KEY-----)'

if git grep -nIE -e "$pattern" -- . ':!scripts/check-secrets.sh'; then
  echo "::error::Possible secret found. Remove it and revoke it."
  exit 1
fi

echo "OK: no secret patterns found."
