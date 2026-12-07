# Lysandra's Homebrew Tap

Official Homebrew Tap for [Tokenfield](https://github.com/Lysandrazyq/tokenfield) (Apple Silicon, macOS 14+).

## Install Tokenfield

```bash
brew install --cask lysandrazyq/tap/tokenfield
```

> On Homebrew 7+, if prompted about an untrusted third-party tap, run `brew trust lysandrazyq/tap` once first.

## Upgrade

```bash
brew upgrade --cask lysandrazyq/tap/tokenfield
```

## First-Launch Note

Open-source builds of Tokenfield are ad-hoc signed (not notarized with Apple). If macOS warns on first launch, open **System Settings → Privacy & Security → Open Anyway**, or run:

```bash
xattr -dr com.apple.quarantine "/Applications/额度终端.app"
```
