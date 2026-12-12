# Homebrew tap of Dorian Bayart

The Mac apps and command-line tools of Dorian Bayart, installed and kept up to date with
[Homebrew](https://brew.sh).

## Install

Homebrew only loads packages from a tap you trust. Trust this one once:

```sh
brew trust dorianbayart/tap
```

Then install what you need:

```sh
brew install dorianbayart/tap/entre-nous   # Entre Nous, the Mac app
brew install dorianbayart/tap/entrenous    # Entre Nous, the terminal command
brew install dorianbayart/tap/brasseur     # Brasseur, the Mac app
```

To trust only one package rather than the whole tap: `brew trust --cask dorianbayart/tap/entre-nous`,
`brew trust --formula dorianbayart/tap/entrenous`, `brew trust --cask dorianbayart/tap/brasseur`.

## What's in it

### Entre Nous

[Entre Nous](https://entrenous.0xdba.dev/) is a clipboard shared between your devices (Mac,
Windows, Linux, Android, iPhone): copy on one, paste on the others. Text, photos, videos, files and
whole folders, end-to-end encrypted, with no account. It comes in two packages, whose names differ
only by a hyphen:

| Package | Kind | What it is |
|---|---|---|
| `entre-nous` | cask | **The Mac app.** It lives in the menu bar and shares what you copy with your other devices on its own; drop a file on its icon to send it. Universal (Apple silicon and Intel), macOS 14 or later. |
| `entrenous` | formula | **The terminal command.** Send and receive text and files from a terminal, a script, a server or an AI agent, e.g. `entrenous send report.pdf`. Needs Node.js, installed with it. [Guide](https://entrenous.0xdba.dev/cli/) |

Both join the same group of devices: install one, the other, or both.

### Brasseur

| Package | Kind | What it is |
|---|---|---|
| `brasseur` | cask | **[Brasseur](https://github.com/dorianbayart/brasseur), Homebrew on autopilot.** A menu bar app that keeps every brew package up to date on its own, with no commands to learn, and updates itself. Apple silicon, macOS 15 or later. |

## Updates

Every hour, a [workflow](.github/workflows/update.yml) looks for a new release of Entre Nous and
Brasseur. When there is one, it updates the version and checksum, checks that the package installs
and passes `brew audit`, and commits. Then:

```sh
brew upgrade entre-nous entrenous
```

Brasseur updates itself.

## Not signed by Apple

The Entre Nous and Brasseur apps are not signed with an Apple developer account. Their casks remove
the macOS quarantine after installing them, so that the first launch is not blocked.

On its first launch, the Entre Nous app may ask for access to its keychain item: choose
**Always Allow**.
