# childish-sambino/tap

Homebrew formulae for small macOS tools.

| Formula | Description |
|---|---|
| [`pacebar`](https://github.com/childish-sambino/pacebar) | Menu bar gauge for Claude Code's 5-hour and weekly usage limits |

## Install Pacebar

```bash
brew tap childish-sambino/tap
brew trust --formula childish-sambino/tap/pacebar
brew install childish-sambino/tap/pacebar
brew services start pacebar
```

Homebrew won't load a formula from a third-party tap until you trust it, and `brew services` and `brew upgrade` need to load it.
