# Homebrew tap for Berth

[Berth](https://github.com/10Pratik01/berth) adds as many docks as you like to your Mac.

```sh
brew install --cask 10Pratik01/berth/berth
```

Update with `brew upgrade --cask berth`, remove with `brew uninstall --cask berth` (add `--zap` to also delete Berth's settings).

## Releasing a new version

1. Publish the Berth release with `Berth.zip` attached.
2. Get the checksum of the uploaded file:
   ```sh
   curl -sL https://github.com/10Pratik01/berth/releases/download/vX.Y.Z/Berth.zip | shasum -a 256
   ```
3. In `Casks/berth.rb`, set `version` and `sha256`, then commit and push.
