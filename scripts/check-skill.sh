#!/usr/bin/env bash
# The skill loads into context every time it runs, so keep it small.
set -euo pipefail

file="plugins/worknotes/skills/wn/SKILL.md"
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

# The plugin directory refuses inline shell and wide tool grants
# from organizations that are not Verified.
if grep -nF '!`' "$file"; then
  echo "::error file=$file::Inline shell is not allowed. Write it as an instruction to Claude."
  exit 1
fi
tools=$(sed -n '2,/^---$/p' "$file" | sed -n 's/^allowed-tools: *//p')
if [ -n "$tools" ] && printf '%s\n' "$tools" | tr ',' '\n' | sed 's/^ *//;s/ *$//' | grep -vqxE 'Read|Grep|Glob|LS'; then
  echo "::error file=$file::allowed-tools may only list Read, Grep, Glob and LS. Got: $tools"
  exit 1
fi

echo "OK: $file has $lines lines (limit $max_lines)."
