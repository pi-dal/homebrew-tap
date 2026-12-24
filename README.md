# pi-dal Homebrew tap

Homebrew packages for pi-dal projects are maintained here rather than in the application repositories.

| Project | Install | Platform |
| --- | --- | --- |
| [SmashMem Desktop](https://github.com/pi-dal/SmashMem) | `brew install --cask pi-dal/tap/smashmem-desktop` | macOS 13+ Universal |
| [smashmem](https://github.com/pi-dal/SmashMem) | `brew install pi-dal/tap/smashmem` | macOS Universal |
| [HerdrAgent](https://github.com/pi-dal/homebrew-tap#herdragent) | `brew install --cask pi-dal/tap/herdr-agent` | macOS 15+ Apple Silicon |
| [Oto](https://github.com/pi-dal/homebrew-tap#oto) | `brew install --cask pi-dal/tap/oto` | macOS 14.2+ Apple Silicon |
| [Agent Explorer](https://github.com/pi-dal/agent-explorer) | `brew install --cask pi-dal/tap/agent-explorer` | macOS Apple Silicon |
| [VoicePi](https://github.com/pi-dal/VoicePi) | `brew install --cask pi-dal/tap/voicepi` | macOS 14+ |
| [sakamoto](https://github.com/pi-dal/sakamoto) | `brew install pi-dal/tap/sakamoto` | macOS |
| [Agy Switch Bar](https://github.com/pi-dal/agy-switch#menu-bar-app) | `brew install --cask pi-dal/tap/agy-switch-bar` | macOS 13+ |
| [agy-switch](https://github.com/pi-dal/agy-switch) | `brew install pi-dal/tap/agy-switch` | macOS |
| [goodnotes-cli](https://github.com/pi-dal/goodnotes-cli) | `brew install pi-dal/tap/goodnotes-cli` | macOS |

The tap is added automatically on first install. For later updates, run `brew update && brew upgrade` (or specify the package). The casks use published release assets and their SHA-256 checksums; update them here when publishing new releases.

## HerdrAgent

Install the macOS 15+ Apple Silicon native PA coordinator app for Herdr & Herdr Core (source repository is private):

```bash
brew install --cask pi-dal/tap/herdr-agent
```

The release is Developer ID signed, Apple notarized, and stapled for Apple Silicon macOS 15+. Intel macOS is not supported by this cask.

## Oto

Install the menu-bar Apple Music vocal capture and practice-pack companion for Oto iOS (source repository is private):

```bash
brew install --cask pi-dal/tap/oto
```

- **macOS version requirement**: **macOS 14.2 (Sonoma) or later** (`LSMinimumSystemVersion = 14.2`). Earlier macOS Sonoma point releases (**14.0 and 14.1**) and macOS 13 (Ventura) or older are **not supported**, because Apple Music playback capture requires the Core Audio Process Taps API (`AudioHardwareCreateProcessTap`) introduced in macOS 14.2. Compatible with macOS 14.2+, macOS 15 (Sequoia), and newer releases.
- **Architecture**: **Apple Silicon (`arm64`) only**. Intel macOS is not supported by this cask.
- **Signing & notarization**: Developer ID signed, Apple notarized, and stapled.
- **Runtime prerequisites**: `uv` (via `mise` or Homebrew) and `ffmpeg` on `PATH` for local `.otopack` generation; optional AI extras (`audio-separator`, `swift-f0`, `pykakasi`, `pycantonese`, `mlx-whisper`) install on demand into `~/Library/Application Support/Oto/venv`.
- **macOS permissions**: Grant **System Settings → Privacy & Security → Screen & System Audio Recording** (for Apple Music audio capture) and **Automation → Music** (for reading now-playing metadata).

## Agent Explorer

Install the macOS Apple Silicon desktop app from [agent-explorer](https://github.com/pi-dal/agent-explorer):

```bash
brew install --cask pi-dal/tap/agent-explorer
```

The release is ad-hoc signed, not notarized; macOS may require **Open Anyway** in Privacy & Security on first launch. Intel macOS is not supported by this cask.

## VoicePi

Install the macOS 14+ menu-bar app from [VoicePi](https://github.com/pi-dal/VoicePi):

```bash
brew install --cask pi-dal/tap/voicepi
```

## Sakamoto desktop

The application repository's [desktop release workflow](https://github.com/pi-dal/sakamoto/blob/main/.github/workflows/desktop-release.yml)
will generate `Casks/sakamoto-desktop.rb` from the public arm64 and Intel ZIPs
only after Developer ID signing, Apple notarization and verification of the
stapled downloads. The cask becomes available after a signed release completes.
Once that cask is published, the GUI install command is:

```bash
brew install --cask pi-dal/tap/sakamoto-desktop
```

This is independent of the CLI formula. Installing the app does not start a
tunnel, install privileged services or delete configuration. The tap CI audits
and installs the cask, checks its signature and notarization ticket, and does
not launch it. A dedicated deploy key allows the release job to update only
this tap.

## sakamoto

A macOS terminal controller for [sing-box](https://github.com/SagerNet/sing-box), with Shadowrocket `.conf` import. Source, documentation, and license: [pi-dal/sakamoto](https://github.com/pi-dal/sakamoto).

```bash
brew install pi-dal/tap/sakamoto
sakamoto version
```

Installation **does not** create a privileged service or start/replace a VPN. For a fresh configuration, copy the sample files from `$(brew --prefix)/share/sakamoto` to `~/.sakamoto`, set your own rules and nodes and a random API secret, generate a config in the TUI, and check it with `sing-box check`. Only then, if desired, run:

```bash
sakamoto setup --check
sakamoto setup
```

The command asks before creating a root launchd service; existing/partial installations are not replaced. **Do not run it over an active legacy daemon.** Follow [the migration guide](https://github.com/pi-dal/sakamoto/blob/main/docs/migration.md) instead. Installing or upgrading the formula does not migrate existing services or reconnect their TUN.

Current formula: **sakamoto v0.2.7** (adds safe `setup`/`setup --check` and DNS generation hardening). Launchd starts the services but **does not reconnect the VPN or protected DNS after a reboot**; reconnect manually and verify. Native protected DNS is opt-in and needs a reviewed administrative root-daemon upgrade through the installed `enable-dns-guard.sh` helper; a formula upgrade alone never changes system DNS. Optional iCloud source sync now discovers the actual local conf and relative includes with `include_conf: true`; old nodes-only consent is preserved until explicit opt-in. Unmatched policy is a click/Enter three-state switch; auto-learning only handles unmatched direct dial timeouts, not HTTP challenges or existing proxy routes. Native Rule/Global/Direct modes require sing-box 1.14.2+, regeneration and one planned reconnect for older configs; subsequent mode switches apply to new connections without restarting the TUN. The user-level watcher exposes `sakamoto recover` to queue fresh group tests for integrations such as pi-proxy-guard, without restarting the TUN. To upgrade later: `brew update && brew upgrade pi-dal/tap/sakamoto`. It builds a versioned source archive with Homebrew's Go build dependency; sing-box is a runtime dependency. No user nodes, API credentials, or generated configurations are published. The separately licensed About portrait's credits are included in the installed `NOTICE.md` and `portrait-license.md`.

**Platform status:** Apple Silicon installation is tested in clean macOS CI. Intel installation is not verified for this release: Homebrew currently has no Intel bottle for the required recent sing-box, and building that upstream dependency from source can take a very long time. Do not treat the macOS Intel path as tested.

## Agy Switch Bar

A menu bar app for switching Antigravity CLI accounts and checking remaining quota. It uses the agy-switch CLI as its backend. Homebrew installs the CLI dependency automatically.

```bash
brew install --cask pi-dal/tap/agy-switch-bar
open -a "Agy Switch Bar"
```

Agy Switch Bar 0.4.0 requires agy-switch 0.5.0 or later. If Homebrew kept an older version, run `brew upgrade pi-dal/tap/agy-switch`. The universal app is ad-hoc signed. Apple has not notarized it, so macOS may block first launch. Review the [terms of use](https://github.com/pi-dal/agy-switch#terms-of-use) before use.

## agy-switch

A terminal UI to switch the Google account used by the Antigravity CLI (`agy`) on macOS. Source, documentation, and license: [pi-dal/agy-switch](https://github.com/pi-dal/agy-switch).

```bash
brew install pi-dal/tap/agy-switch
agy-switch
```

Account switching is not an official Antigravity feature. Read the [Terms of use](https://github.com/pi-dal/agy-switch#terms-of-use) section before use, and use it only with your own accounts.

## goodnotes-cli

Local macOS CLI (`goodnotes`) for `Goodnotes.app` — headless read-only container inspection, handwriting OCR & PDF search, PDF/Markdown/PNG export, and sync-safe notebook creation & PDF page editing. Source, documentation, and license: [pi-dal/goodnotes-cli](https://github.com/pi-dal/goodnotes-cli).

```bash
brew install pi-dal/tap/goodnotes-cli
goodnotes status
```

## SmashMem Desktop & CLI

Native macOS Three-Layer Graph (`M0 / E / D`) memory workbench built in Go + MyGo on SMASH, with embedded PostgreSQL 16, TUI (`smashmem tui`), CLI, MCP (`stdio` & HTTP), OpenAPI 3.1 (`/docs`), local Magpie gateway integration, and `pi` / `codex` / `claude code` / `agy` session importers. Source and license: [pi-dal/SmashMem](https://github.com/pi-dal/SmashMem).

```bash
brew install pi-dal/tap/smashmem
brew install --cask pi-dal/tap/smashmem-desktop
```

The desktop cask is universal (Apple Silicon + Intel), ad-hoc signed, and not notarized; macOS may require **Open Anyway** in Privacy & Security on first launch.
