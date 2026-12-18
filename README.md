# homebrew-vega

Homebrew tap for [Vega](https://github.com/SanderBreivik/Vega), a menu bar app that picks which browser opens your links.

```bash
brew install --cask SanderBreivik/vega/vega
```

The cask preserves macOS quarantine protections. Vega is ad-hoc signed and has
not been notarized by Apple. If macOS asks for approval, see the
[first launch instructions](https://github.com/SanderBreivik/Vega#first-launch).

## Maintaining the tap

After a new Vega release, update `version` and `sha256` in `Casks/vega.rb`.
