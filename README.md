# Homebrew tap of Dorian Bayart

```sh
brew install dorianbayart/tap/entrenous
brew install --cask dorianbayart/tap/brasseur
```

| Formula | |
|---|---|
| `entrenous` | [Entre Nous](https://github.com/dorianbayart/entre-nous) in the terminal: send and receive text and files between your devices, end-to-end encrypted, no account. Guide: [docs/en/cli.md](https://github.com/dorianbayart/entre-nous/blob/master/docs/en/cli.md) |

| Cask | |
|---|---|
| `brasseur` | [Brasseur](https://github.com/dorianbayart/brasseur): Homebrew without the terminal. A macOS app that keeps your packages up to date on its own, and updates itself. Apple silicon, macOS 15 or later. |

Updated within the hour after each release of Entre Nous or Brasseur: `brew upgrade entrenous`.
Brasseur updates itself.

Brasseur is not signed with an Apple developer account: the cask removes the macOS quarantine
after installing it, so that the first launch is not blocked.
