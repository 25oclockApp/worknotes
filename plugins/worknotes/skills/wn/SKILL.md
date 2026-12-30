---
name: wn
description: Work notes — list, find, load or save long-term notes per work item, stored locally as Markdown
argument-hint: "[<name> | save | refresh history <name> | load <name> | find <symptom words>]"
disable-model-invocation: true
allowed-tools: Read, Grep, Glob
---

If the user's CLAUDE.md rules conflict with this file, CLAUDE.md wins.

Notes folder: ${user_config.notes_dir}/ (a leading `~` means the home folder).

Auto-save: ${user_config.autosave}

For today's date, use the date from your context, as YYYY-MM-DD.

Below, `<notes>` means the notes folder above. Use the Glob, Grep and Read
tools to look at notes. Use Write and Edit to change them; Write creates
missing folders. If `<notes>/INDEX.md` is missing, create it on the first save.

- A work item is a piece of work, not a repo. One item can cover many repos,
  clusters and tickets.
- Each item is `<notes>/<name>/context.md`, plus `<notes>/<name>/history.md`
  for old facts and a dated log. `<notes>/INDEX.md` has one line per item.
- Never create work-memory files anywhere else. Never put work facts in the
  built-in project memory.
- Never read `history.md` unless the user asks, or `find` or `refresh history`
  needs it (see below).

Arguments from the user: `$ARGUMENTS`

Pick the mode from the arguments.

## No arguments: list

Show `INDEX.md` as a short table. Do not open any `context.md`.

## `find <words>`: search when the problem is not clear yet

Use this when the user troubleshoots and does not know which item is related.

1. Read `INDEX.md`.
2. Grep every `<notes>/*/context.md` for each word given (case-insensitive).
   Words are things like error text, hostnames, IPs, status codes, service,
   repo, cluster or ticket names. Also try one or two obvious variants
   (e.g. `502` and `bad gateway`, a hostname and its domain). Show only the
   matching lines, with a few lines of context, grouped by item.
3. Name the item(s) that match best, and why, in one line each.
4. Then read only the matching sections (the section around the hits, plus
   Current state) of the best item. Do not read whole files unless asked.
5. If nothing matches, grep `<notes>/*/history.md` the same way. If that
   also finds nothing, say so in one line. Do not create an item.

## `load <name>`: read one item

1. Read `<notes>/<name>/context.md`. Read Current state, Next steps and
   Discoveries first. Read the rest only when the task needs it.
2. If the item does not exist, show `INDEX.md` and suggest the closest name.
3. Reply with a 3-5 line summary of Current state and open problems. No more.

## `save` or `<name>`: save (create or update)

Save what this conversation learned into the item.

- `<name>`: save into that item.
- `save` with no name: save into the item loaded or saved earlier in this
  conversation. If there is none, ask for the name. Do not guess.
- `save`, `load`, `find` and `refresh` are not valid item names.

1. If `<notes>/<name>/context.md` does not exist, create it with exactly
   these sections, in this order:
   `## Goal`, `## Environment`, `## Discoveries`, `## Decisions`,
   `## Useful commands`, `## Current state`, `## Next steps`.
2. If it exists, read it fully first, then **merge**:
   - Put each new fact in the right section.
   - Update facts that changed instead of adding a second version. Delete
     what is now wrong.
   - No duplicates. Keep the structure.
3. Content rules:
   - Only useful long-term context: repos and how they relate, clusters, IPs,
     tickets, problems found with cause and fix (or "still open"), decisions
     and why, commands that worked, traps. Not the conversation itself.
   - **Never save secrets**: tokens, passwords, API keys, certificates,
     kubeconfigs, private keys, credential file contents. Account IDs, zone
     IDs and resource names are fine.
   - Environment lists **every** related repo, cluster and system, so the
     item can be found from any of them.
   - Current state starts with `As of <today's date>`. Keep it and Next steps
     current.
   - Link related items with a relative path, e.g. `../other-item/context.md`.
   - Simple English, short lines, tables where they help.
   - Keep `context.md` under ~150 lines. When it is over, move Discoveries and
     Decisions that are no longer active to `history.md` (same folder, under
     `## Moved from context.md`). Do not read the rest of `history.md` for this;
     just append.
4. Append one line to `history.md` (create it if missing, with a `## Log`
   section): `- <today's date> — <what changed, one line>`.
5. Update `INDEX.md`. Add or refresh exactly one line for the item:
   `- **<name>** — <one-line goal> — repos: <a, b> — keywords: <symptoms, hosts, tickets>`
   Keywords should help `find` later: error strings, hostnames, ticket IDs.
6. Show a short summary (max ~8 bullets) of what you add, change, move or
   delete.
   - Auto-save is `false` (default): show it **before** writing, then **wait
     for the user's OK**.
   - Auto-save is `true`: write at once, with no OK.
     Show the summary **after** writing. All other rules still apply.
7. If this conversation learned nothing new for that item, say so and do not
   write.

Use kebab-case names. Do not create, rename or delete an item unless the user
asks, with this command or in plain words naming the item.

## `refresh history <name>`: clean one item's history

Use this when `history.md` has grown long or messy.

1. Read `<notes>/<name>/history.md` fully. If the item does not exist, show
   `INDEX.md` and suggest the closest name.
2. Rewrite it, keeping the same two sections (`## Log`, `## Moved from context.md`):
   - Merge log lines for the same day or the same change into one line.
   - Remove exact duplicates and facts that are now wrong or already in
     `context.md`.
   - Keep dates and the order (oldest first). Keep every fact that could
     still help a later `find`: error text, hostnames, ticket IDs, causes.
   - Never add secrets. Do not touch `context.md` or `INDEX.md`.
3. Add one log line: `- <today's date> — history refreshed (<N> lines to <M>)`.
4. Same OK rule as save: auto-save `false` means show the summary (lines
   merged, lines removed) and wait for the OK before writing. `true` means
   write at once and show the summary after.

## Check before you answer

- Save: with auto-save `false`, you waited for the OK. With `true`, you did not.
- Save: the 7 sections exist, in order, and nothing is duplicated.
- Save: no secrets (tokens, passwords, keys, certs, kubeconfigs, credential contents).
- Save: Current state starts with `As of <today's date>`; Next steps is current.
- Save: `context.md` is under ~150 lines, and one dated line was added to `history.md`.
- Save: the item's line in `INDEX.md` is added or refreshed.
- Refresh: only `history.md` changed, no useful fact was lost, one log line added.
- Any mode: nothing was written to built-in project memory or outside `<notes>`.
- Find/load: only the needed sections were read, not whole files.
