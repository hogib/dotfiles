# dotfiles

Personal configuration files for my Linux setup, managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Structure

Each top-level directory is a Stow package. Running `stow <package>` from the repo root symlinks the contents into `$HOME`.

```
dotfiles/
├── bash/   # Bash port of the zsh setup, for machines without zsh
├── git/    # Git config
├── hypr/   # Hyprland window manager (hypridle)
├── kitty/  # Kitty terminal
├── niri/   # Niri Wayland compositor
├── nvim/   # Neovim editor
├── tmux/   # Tmux + TPM plugins
└── zsh/    # Zsh shell, oh-my-zsh; aliases & functions in .config/zsh/
```

## Contents

### Bash (`bash/`)
`.bashrc` plus `.config/bash/{aliases,functions,weird}.bash`: the same aliases and functions as the
zsh package, for servers where only bash is available. Uses eza, bat, fzf, zoxide, direnv, starship
(in place of powerlevel10k), vi editing mode, history search on the arrow keys and bash-completion;
optional ble.sh for autosuggestions and syntax highlighting, advcpmv for the `cp`/`mv` aliases.
Zsh-only features (suffix and global aliases, fzf-tab) have no equivalent; `o FILE` opens by extension.

### Git (`git/`)
Global `.gitconfig`: rebase on pull, zdiff3 conflicts, histogram diffs, SSH for GitHub URLs.

### Hyprland (`hypr/`)
Hyprland window-manager config, currently containing an **hypridle** idle-management configuration.

### Kitty (`kitty/`)
Kitty terminal config and theme.

### Niri (`niri/`)
Full [Niri](https://github.com/YaLTeR/niri) Wayland compositor setup, using the [Noctalia](https://github.com/noctalia-dev/noctalia-shell) shell, split across several KDL files:

| File | Purpose |
|---|---|
| `config.kdl` | Main config entry point |
| `binds.kdl` | Keyboard / mouse bindings (Turkish Q layout) |
| `decorations.kdl` | Layout, focus ring, shadows & background effects |
| `env.kdl` | Environment variables |
| `inputs.kdl` | Keyboard, touchpad & mouse settings |
| `laptop.kdl` | Laptop-specific settings (lid switch) |
| `startup.kdl` | Autostart applications |
| `windowrules.kdl` | Per-application window rules |
| `workspaces.kdl` | Named workspaces |
| `monitors.kdl` | Machine-specific outputs (optional, not tracked) |

### Neovim (`nvim/`)
Lua-based Neovim config using [lazy.nvim](https://github.com/folke/lazy.nvim) as plugin manager. Entry point: `init.lua` → `Config/`.

### Tmux (`tmux/`)
`C-a` prefix, vim-style pane navigation, status bar on top via [tmux-powerkit](https://github.com/fabioluciano/tmux-powerkit). Plugins are managed by [TPM](https://github.com/tmux-plugins/tpm) and are not tracked.

### Zsh (`zsh/`)
Oh-My-Zsh setup with [Powerlevel10k](https://github.com/romkatv/powerlevel10k) theme and the following plugins:

`you-should-use` · `git` · `fzf-tab` · `archlinux` · `zsh-autosuggestions` · `extract` · `web-search` · `colored-man-pages` · `rust` · `rsync` · `cp` · `sudo` · `kitty` · `zsh-history-substring-search` · `zsh-vi-mode` · `fast-syntax-highlighting`

Key tools wired up in `.zshrc`:

| Tool | Role |
|---|---|
| [eza](https://github.com/eza-community/eza) | `ls` / `ll` / `tree` replacement |
| [bat](https://github.com/sharkdp/bat) | `cat` replacement |
| [fzf](https://github.com/junegunn/fzf) | Fuzzy finder |
| [zoxide](https://github.com/ajeetdsouza/zoxide) | Smart `cd` |
| [direnv](https://direnv.net/) | Per-directory env vars |

## Installation

> **Requires:** git, GNU Stow

```bash
# Clone
git clone https://github.com/hogib/dotfiles ~/dotfiles
cd ~/dotfiles

# Interactive menu (platform, packages, options)
./install.sh

# Or non-interactive
./install.sh -p pacman zsh nvim tmux   # deps + stow selected packages
./install.sh -p brew -a --no-deps      # stow everything, install nothing
./install.sh -n -a                     # dry run
./install.sh -h                        # all options
```

`install.sh` installs packages with apt, pacman or brew (auto-detected, override with `-p`), clones
oh-my-zsh, powerlevel10k, the zsh plugins and TPM, and moves any conflicting files to
`~/.dotfiles-backup/<timestamp>/` before stowing. Afterwards, inside tmux: `prefix + I`.

`latex` is a deps-only package (nothing to stow) for the vimtex setup in `nvim/`: a full TeX
distribution (MacTeX / `texlive` / `texlive-full`), latexmk, biber, chktex, tex-fmt and a PDF viewer
with SyncTeX (Skim on macOS, zathura on Linux). It's a multi-GB download.

Manual alternative: `stow git hypr kitty niri nvim tmux zsh`.

## License

[MIT](LICENSE)
