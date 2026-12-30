# worknotes

Local work notes for Claude Code. One note per **work item**, across many repos.
Save, load, and find by error text or hostname. Plain Markdown, no network, no dependencies.

Claude Code starts every session cold. `worknotes` lets you save what a session
learned, and load it again in any later session, in any repo.

![Example: save notes in payments-api, then find them from gateway-config with the words 502 and api.example.com](assets/demo.gif)

*Example session with made-up data. Real output can look a little different.*

## Why

- **Per work item, not per repo.** One item can cover many repos, clusters and tickets.
- **Merge, not append.** A save updates facts, removes wrong ones and avoids
  duplicates, so notes stay small and cheap to load.
- **Find by symptom.** `find 502 api.example.com` greps all notes when you
  don't know yet which item a problem belongs to.
- **Small reads.** `load` reads only Current state, Next steps and Discoveries first.
- **Cheap to keep installed.** About 30 tokens per session. The skill itself
  (about 1.7k tokens) loads only when you run it.
- **Local and simple.** Plain Markdown files in a folder you choose. No hooks,
  no background service, no database, no network calls.
- **You decide what is saved.** Nothing is saved until you run a save command.
  By default Claude shows what it will change and waits for your OK. You can
  turn on auto-save to skip the OK (see Settings).

## Install

`worknotes` is made for **Claude Code on your computer**. In Claude chat, files may
not be kept, so notes can be lost.

In Claude Code:

```text
/plugin marketplace add 25oclockApp/worknotes
/plugin install worknotes@worknotes
```

## Use

| Command | What it does |
| --- | --- |
| `/worknotes:wn` | List all items (reads only `INDEX.md`) |
| `/worknotes:wn <name>` | Save this session into item `<name>` (create or update) |
| `/worknotes:wn save` | Save into the item you loaded or saved earlier in this session |
| `/worknotes:wn refresh history <name>` | Clean `history.md`: merge and remove duplicate lines |
| `/worknotes:wn load <name>` | Load one item and show a 3-5 line summary |
| `/worknotes:wn find <words>` | Find items by error text, hostname, IP, ticket, repo |

Item names are kebab-case, for example `payments-timeout`.

## Files

```text
~/worknotes/
├── INDEX.md                 # one line per item: goal, repos, keywords
└── <name>/
    ├── context.md           # Goal, Environment, Discoveries, Decisions,
    │                        # Useful commands, Current state, Next steps
    └── history.md           # dated log + old facts moved out of context.md
```

`context.md` is kept under about 150 lines. Old facts move to `history.md`,
which is only read by `find` when nothing matches in `context.md`.

## Settings

The defaults work without setup. To change them, run
`/plugin configure worknotes@worknotes` in Claude Code, or use `/config`.

- **Notes folder:** `~/worknotes/` by default.
- **Auto-save:** off by default. Turn it on to skip the final OK. `wn save` and
  `wn <name>` then update `context.md`, `history.md` and `INDEX.md` at once, and
  show the summary after. Secrets are still never saved.
- **Fewer permission prompts:** Claude Code asks before each write to the notes
  folder. To allow writes there, add this to `~/.claude/settings.json`
  (use your own folder if you changed it):
  `"permissions": { "allow": ["Edit(~/worknotes/**)"] }`.
  Auto-save skips only the plugin's own OK, not these prompts.
- **History:** make the notes folder a git repo with no remote
  (`git init`) to keep every version, fully local.

## Privacy

- Notes are never saved with secrets: the skill tells Claude to leave out
  tokens, passwords, keys, certificates and kubeconfigs. Check your notes anyway.
- Files stay on your machine. Like any Claude Code session, the parts Claude
  reads are sent to the model you use.

## Help

- **The command does not show up after install:** run `/reload-plugins`, or
  restart Claude Code.
- **The list is empty, but you have notes:** check the notes folder in
  `/config`.
- **Claude asks for permission on every save:** see "Fewer permission prompts"
  in [Settings](#settings).
- **Questions and bugs:** [open an issue](https://github.com/25oclockApp/worknotes/issues).
- **Security problems:** do not open an issue. See [SECURITY.md](https://github.com/25oclockApp/worknotes/blob/main/SECURITY.md).

## License

[MIT](https://github.com/25oclockApp/worknotes/blob/main/LICENSE)
