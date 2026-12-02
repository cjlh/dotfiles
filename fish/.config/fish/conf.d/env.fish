# Environment variables

set fish_greeting ""

fish_add_path "/usr/local/bin"

# Homebrew
fish_add_path "$HOME/.local/bin"
fish_add_path "/opt/homebrew/bin"

# Global bun (`bun add -g ...`)
fish_add_path "$HOME/.bun/bin"

# subl utility
fish_add_path "/Applications/Sublime Text.app/Contents/SharedSupport/bin"

set -gx EDITOR nvim
set -gx PAGER nvimpager
set -gx MANPAGER 'nvim +Man!'

set -gx HOMEBREW_NO_ANALYTICS 1
set -gx RIPGREP_CONFIG_PATH "$HOME/.config/ripgrep/config"
