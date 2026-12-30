# worknotes

Local work notes for Claude Code. One note per **work item**, across many repos.
Save, load, and find by error text or hostname. Plain Markdown, no network, no dependencies.

Claude Code starts every session cold. `worknotes` lets you save what a session
learned, and load it again in any later session, in any repo.

![Example: save notes in payments-api, then find them from gateway-config with the words 502 and api.example.com](plugins/worknotes/assets/demo.gif)

*Example session with made-up data. Real output can look a little different.*

## Install

In Claude Code:

```text
/plugin marketplace add 25oclockApp/worknotes
/plugin install worknotes@worknotes
```

## Docs

How to use it, settings, privacy and help: [plugins/worknotes/README.md](plugins/worknotes/README.md).

## Repository layout

- `plugins/worknotes/`: the plugin. Only this folder is installed.
- `.claude-plugin/marketplace.json`: makes this repo a marketplace.
- Everything else (CI, scripts, contributor docs) is for development only.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Security problems: see [SECURITY.md](SECURITY.md).

## License

[MIT](LICENSE)
