# homebrew-vega

Homebrew tap for [Vega](https://github.com/SanderBreivik/Vega), a menu bar app that picks which browser opens your links.

```bash
brew install --cask SanderBreivik/vega/vega
```

The cask removes the macOS quarantine flag after installing, because Vega is not notarized.
After a new Vega release, update `version` and `sha256` in `Casks/vega.rb`.
