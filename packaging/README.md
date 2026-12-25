# Mineville installer source

The [MIT licence](LICENSE) covers the three installer scripts here and the [build workflow](../.github/workflows/installers.yml). The Mineville icon, game, updater and bundled software are outside that grant. See the [game licence](../LICENSE.md) and the component notices included with the game.

These scripts package **prebuilt binaries**. Reading them shows how the installers work. It does not show the source code of the game or prove that the binaries are safe.

For version 5.0.4 Beta, see the [Windows build](https://github.com/duskybacon-lab/Mineville-Releases/actions/runs/51796553240), [Intel Mac test](https://github.com/duskybacon-lab/Mineville-Releases/actions/runs/51796584458) and [Apple silicon build](https://github.com/duskybacon-lab/Mineville-Releases/actions/runs/51796587290). Each run links to the exact scripts used. These tests cover installation and headless startup. They do not test desktop security prompts, graphics performance or a full play session.

## What gets installed

| Platform | Location | Behaviour |
| --- | --- | --- |
| [Windows](Mineville.iss) | `%LOCALAPPDATA%\Programs\Mineville` | Installs for the current user, with a Start menu entry, optional desktop shortcut and uninstaller. Includes the existing game updater and the cloudflared connector used for online hosting. |
| [macOS](macos.sh) | `/Applications/Mineville.app` | Installs a universal app bundle and its licence notices. The package has no preinstall or postinstall scripts. It uses no Windows executables. |

Neither installer needs to download game files during installation. Quitting the game first avoids replacing files while they are in use.

## Build from a clean checkout

1. Review the [Windows build script](windows.ps1), [Inno Setup project](Mineville.iss) or [Mac build script](macos.sh). Each platform script downloads a versioned archive and checks its SHA-256 digest before unpacking it.
2. On Windows with PowerShell 7 and Inno Setup 6, run `pwsh -File packaging/windows.ps1`. On macOS with Apple's developer tools, run `bash packaging/macos.sh`.
3. Find the installer under `out/`. The automatic installation tests run only in GitHub Actions. Build timestamps and local tool versions can change the resulting installer hash.

The [manual workflow](../.github/workflows/installers.yml) builds on standard GitHub-hosted runners and keeps test artifacts for one day. It has read-only repository access. Publishing to Releases is a separate step.
