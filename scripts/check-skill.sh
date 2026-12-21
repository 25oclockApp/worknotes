#!/usr/bin/env bash
# The skill loads into context every time it runs, so keep it small.
set -euo pipefail

file="skills/wn/SKILL.md"
max_lines=160

lines=$(wc -l < "$file")
if [ "$lines" -gt "$max_lines" ]; then
  echo "::error file=$file::$file has $lines lines. The limit is $max_lines. Make it smaller."
  exit 1
fi

# Front matter must start on line 1 and include name and description.
[ "$(head -n 1 "$file")" = "---" ] || { echo "::error file=$file::Missing front matter"; exit 1; }
for key in name description; do
  sed -n '2,/^---$/p' "$file" | grep -q "^$key:" \
    || { echo "::error file=$file::Front matter is missing '$key'"; exit 1; }
done

echo "OK: $file has $lines lines (limit $max_lines)."
