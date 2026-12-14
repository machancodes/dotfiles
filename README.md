# dotfiles

Configs of Machan C0des.

Each top-level directory is a [GNU Stow](https://www.gnu.org/software/stow/) package whose contents mirror `$HOME`.

| Package      | What it configures                         |
| ------------ | ------------------------------------------ |
| `borders`    | JankyBorders window borders                |
| `git`        | Global git ignore                          |
| `kanata`     | Kanata keyboard remapping                  |
| `nvim-base`  | Neovim (`NVIM_APPNAME=nvim-base`)          |
| `rex`        | Rex terminal                               |
| `sketchybar` | SketchyBar status bar, items and plugins   |
| `skhd`       | skhd hotkey daemon                         |
| `yabai`      | yabai tiling window manager                |
| `zsh`        | `.zshrc`, `.zprofile`, `.zshenv`           |

## Install

```sh
git clone git@github.com:machancodes/dotfiles.git ~/codes/dotfiles
cd ~/codes/dotfiles
stow -t ~ zsh git nvim-base   # or any subset of packages
```

Remove a package's symlinks with `stow -D -t ~ <package>`.
