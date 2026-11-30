# kuehlpaul/tap

Homebrew tap for [Odo](https://github.com/kuehlpaul/AI-Dashboard), a macOS menu bar app that summarises your Claude Code usage.

```sh
brew install --cask kuehlpaul/tap/odo
```

Odo is not signed with an Apple developer certificate, so macOS asks you to allow it once: System Settings → Privacy & Security → "Open Anyway".

Update with `brew upgrade --cask odo`, remove with `brew uninstall --cask odo` (add `--zap` to also delete its settings).
