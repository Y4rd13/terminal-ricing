# macOS

The [ubuntu-wsl](../ubuntu-wsl/) setup on a Mac: the same WezTerm config (Claude Code state
on the tabs, F1 keys help, ⚙ Settings page, clickable `#N` / Jira keys / `file:line`,
layout save and restore), the same `.zshrc` with Powerlevel10k, tmux, btop and fastfetch.
Packages come from Homebrew instead of apt, and WezTerm runs natively, so there is no WSL
domain and no `browser-pick` (`open` already uses the default browser).

## Install

```bash
# Homebrew first, if it is not there: https://brew.sh
brew install bash          # setup.sh needs bash 4.3+; macOS ships 3.2
./setup.sh configure       # choose "macOS"
```

`setup.sh` re-runs itself under Homebrew's bash when started with the system one. It
installs with `brew install` / `brew install --cask` (no sudo), clones Powerlevel10k to
`~/powerlevel10k`, TPM and LazyVim, and symlinks the dotfiles below, backing up anything it
replaces to `~/.terminal-ricing-backup-<date>/`.

| File | Goes to |
|------|---------|
| `.zshrc`, `.zprofile`, `.p10k.zsh`, `.ripgreprc`, `.tmux.conf` | `~/` |
| `.config/wezterm/wezterm.lua` | `~/.config/wezterm/` |
| `.config/btop/btop.conf`, `.config/fastfetch/config.jsonc` | `~/.config/` |

Link settings (editor for `file:line`, Jira site and prefixes) and the ⚙ Settings choices
live in `~/.wezterm-settings.json`, outside the repo.

## Differences from ubuntu-wsl

- **Shell**: WezTerm starts `/bin/zsh -l` in `~`. `.zprofile` puts Homebrew on the PATH and
  runs fastfetch; `.zshrc` loads fzf, zsh-autosuggestions and zsh-syntax-highlighting from
  Homebrew (or from `~/.zsh/<plugin>` if you cloned them there).
- **Keys**: the same Ctrl-based bindings as on Windows. WezTerm's own macOS defaults
  (Cmd+C/V, Cmd+T, Cmd+W, Cmd+1..9) keep working on top. The left Option key sends Alt
  (fzf's Alt+C, Alt+arrows to resize panes); the right one still types `@`, `#`, `~`.
- **Notifications**: Claude Code "finished" / "needs you" toasts go to Notification
  Center. Allow WezTerm in System Settings › Notifications the first time it asks.
- **Look**: macOS blur behind the window (`macos_window_background_blur`), WebGpu (Metal).

## macOS shortcuts that collide

macOS takes these before WezTerm sees them. To use them as on Windows, turn them off in
**System Settings › Keyboard › Keyboard Shortcuts**:

| WezTerm | macOS default | Where to turn it off |
|---------|---------------|----------------------|
| Ctrl+←/→ (pane left/right) | Move between Spaces | Mission Control |
| Ctrl+↑/↓ (pane up/down) | Mission Control / App windows | Mission Control |
| Ctrl+Space (leader) | Select the previous input source | Input Sources |

## First run

1. Open WezTerm from Applications. If macOS blocks it, right-click › Open once.
2. The first launch downloads the `bar.wezterm` plugin from GitHub.
3. `p10k configure` if you want a different prompt; the shipped `.p10k.zsh` is the WSL one.
4. In tmux: `Ctrl+a` then `I` installs the plugins.
