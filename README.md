# Pulse Hub for macOS

This tap installs [Pulse Hub](https://github.com/One-h/pulse-hub) for Apple Silicon or Intel Macs. The app is **not notarized by Apple**. Only continue if you trust the publisher and have checked the [release and SHA256SUMS.txt](https://github.com/One-h/pulse-hub/releases/latest).

```sh
brew install --cask One-h/tap/pulse-hub
```

If Homebrew requests trust, review the [cask](Casks/pulse-hub.rb) first. If you trust it, run `brew trust --cask One-h/tap/pulse-hub` and retry the install.

## First launch

If macOS cannot verify the developer, try opening Pulse Hub, then choose **System Settings → Privacy & Security → Open Anyway** ([Apple guidance](https://support.apple.com/en-us/102445)). Stop if macOS reports malware or a damaged app.

For a verified copy you trust, this optional command recursively clears **all extended attributes**, including quarantine, from the default app bundle. The cask never runs it automatically.

```sh
xattr -cr "/Applications/Pulse Hub.app"
```

Homebrew 7.0.21 rejects `--no-quarantine`. Use the standard install above. Only on older versions that support the flag, and only if you trust the download, you can opt out of quarantine at install time with `brew install --cask --no-quarantine One-h/tap/pulse-hub`.
