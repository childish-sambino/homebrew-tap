# childish-sambino/tap

Homebrew formulae for small macOS tools.

| Formula | Description |
|---|---|
| [`pacebar`](https://github.com/childish-sambino/pacebar) | Menu bar gauge for Claude Code's 5-hour, weekly, and monthly spend limits |
| [`blockyard`](https://github.com/childish-sambino/blockyard) | Run Minecraft Bedrock worlds in Docker and build mazes and houses in them |
| [`backchannel`](https://github.com/childish-sambino/backchannel) | Transcribe iPhone call recordings from Apple Notes with a speaker per side |

## Install Pacebar

```bash
brew tap childish-sambino/tap
brew trust --formula childish-sambino/tap/pacebar
brew install childish-sambino/tap/pacebar
brew services start pacebar
```

Homebrew won't load a formula from a third-party tap until you trust it, and `brew services` and `brew upgrade` need to load it.

## Install Blockyard

```bash
brew tap childish-sambino/tap
brew trust --formula childish-sambino/tap/blockyard
brew install childish-sambino/tap/blockyard
```

`brew install` prints caveats covering Docker, Rosetta on Apple silicon, and keeping the dashboard running in the background.

## Install Backchannel

```bash
brew tap childish-sambino/tap
brew trust --formula childish-sambino/tap/backchannel
brew install childish-sambino/tap/backchannel
backchannel setup
```

`backchannel setup` downloads the Whisper and voice activity models (about 550 MB) to `~/.cache/whisper`. `brew install` prints caveats covering Full Disk Access.

## Updating a formula

Release the tool first: tag it and create the GitHub release, as its own README's Releasing section says. Then:

1. In `Formula/<name>.rb`, point `url` at the new tag's tarball and set `sha256` to the output of `curl -fsSL <url> | shasum -a 256`.
2. Commit as `feat: update <name> to X.Y.Z` and push.
3. Pull the tap into Homebrew's own clone and check it there. Homebrew only installs formulae from a tap, so this has to come after the push:

   ```bash
   brew update --force
   git -C "$(brew --repo childish-sambino/tap)" log --oneline -1   # should be the commit you just pushed
   brew audit --strict childish-sambino/tap/<name>
   brew upgrade childish-sambino/tap/<name>
   brew test childish-sambino/tap/<name>
   brew services restart <name>   # for formulae with a service
   ```

   Plain `brew update` asks GitHub's API for the tap's latest commit and skips the fetch when the answer hasn't changed. Right after a push, the API can still report the old commit, so `brew update` quietly leaves the old formula in place and the audit checks stale code. `--force` always fetches.

A wrong `sha256` fails the upgrade with a checksum mismatch. Fix it in a new commit, never by moving the tool's tag.
