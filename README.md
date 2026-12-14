# KrishanAssi's Homebrew tap

Mac apps by Krishan Assi, installable with [Homebrew](https://brew.sh).

## DiskFox

[DiskFox](https://diskfox.app/) is a disk space analyzer for macOS that keeps a dated history of your storage, shows what grew and its likely cause, and moves files to the Trash only after you review them.

```sh
brew install --cask krishanassi/tap/diskfox
```

Homebrew asks once whether to trust this tap, because it isn't one of Homebrew's own. Answer yes to continue.

- Paid app with a 14-day free trial (no card needed). A licence unlocks the same download.
- macOS 14 Sonoma or later, Apple silicon and Intel.
- DiskFox updates itself, so `brew upgrade` isn't needed for new versions.

To remove it, including its settings and caches:

```sh
brew uninstall --zap --cask krishanassi/tap/diskfox
```

## whatgrew

[whatgrew](https://github.com/KrishanAssi/whatgrew) is a free, open-source command-line tool that shows what grew on your Mac's disk since the last check. It only reads folder sizes and never uses the network.

```sh
brew install krishanassi/tap/whatgrew
```

Questions or problems: support@diskfox.app
