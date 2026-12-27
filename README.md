# Peglane for Homebrew

[Peglane](https://github.com/owayo/peglane) is a shared Kanban board for Claude Code and Codex. This cask installs the Apple silicon PKG from GitHub Releases.

## Install

Run the command in Terminal while logged in to the Mac. The installer needs administrator privileges. If you installed Peglane from source or with a standalone PKG, [remove that copy first](https://github.com/owayo/peglane/blob/main/packaging/README.md).

```sh
brew install --cask owayo/peglane/peglane
peglane status --json
```

Open Peglane from Applications. The PKG links the CLI at `/usr/local/bin/peglane` and starts the daemon for your account now and at login.

The PKG is unsigned. The app has an ad hoc signature and has not been notarized by Apple. See [Apple’s guidance on opening apps safely](https://support.apple.com/102445).

## Update or uninstall

Save your work, quit Peglane from the menu bar and close Peglane MCP sessions first. Use the same macOS account you used for installation.

```sh
brew update
brew upgrade --cask owayo/peglane/peglane
```

Reconnect MCP after upgrading. To remove the app, CLI and login agent while keeping your settings, cards and attachments, run

```sh
brew uninstall --cask owayo/peglane/peglane
```

For setup and usage, see the [English guide](https://github.com/owayo/peglane) or [日本語のガイド](https://github.com/owayo/peglane/blob/main/README.ja.md).
