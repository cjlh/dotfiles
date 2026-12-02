# dotfiles

## Usage

Instructions assume use of [GNU Stow](https://www.gnu.org/software/stow/):

```sh
brew install stow
```

To perform a dry run:

```sh
stow -nv */
```

To install apps and link configs:

```sh
# Packages used by tools and commands
brew install uv oven-sh/bun/bun lazydocker lazygit ripgrep

# Utility scripts - `~/.local/bin/` must be on `PATH`
stow scripts

# asdf for managing Node runtimes (https://github.com/asdf-vm/asdf)
brew install asdf
stow asdf

# Agent skills
mkdir -p ~/.claude/skills  # avoid symlinking entire skills directory
stow skills

# Status line for coding agents - see statusline/README.md for per-harness configuration
stow statusline

# Neovim (https://github.com/neovim/neovim)
brew install neovim fd tree-sitter tree-sitter-cli
stow neovim

# nvimpager (https://github.com/lucc/nvimpager)
brew install nvimpager
stow nvimpager

# Git
stow git
git config --global include.path ~/.gitconfig.d/shared

# ripgrep
stow ripgrep

# Kitty terminal (https://github.com/kovidgoyal/kitty)
brew install --cask kitty
stow kitty
# Copy and update per-machine tab settings and status providers as desired
cp kitty/.config/kitty/tab_bar{.example,}.toml

# Fish shell (https://github.com/fish-shell/fish-shell)
brew install fish
mkdir -p ~/.config/fish/functions ~/.config/fish/conf.d
stow fish

# pi (https://github.com/earendil-works/pi)
bun add -g --ignore-scripts @earendil-works/pi-coding-agent

# Zed editor (https://github.com/zed-industries/zed)
brew install --cask zed
stow zed

# DockDoor for alt+tab functionality on Mac (https://github.com/ejbills/DockDoor)
brew install --cask dockdoor
./dockdoor/apply_config.sh
```
