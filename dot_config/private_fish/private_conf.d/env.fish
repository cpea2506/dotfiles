fish_add_path --path ~/.local/bin

# Drops entries from /etc/paths.d but do not exist on the machine
set -gx PATH (path filter -d $PATH)

set -gx EDITOR nvim
set -gx XDG_CONFIG_HOME ~/.config
set -gx AI_EDITOR claude

# Brew
set -gx HOMEBREW_BAT 1
set -gx HOMEBREW_NO_ENV_HINTS 1

# Hide fish greeting
set -g fish_greeting
