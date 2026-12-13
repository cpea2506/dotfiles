status is-interactive || exit

# Keep ~/.config/homebrew/Brewfile in sync after package changes.
function _brewfile_refresh --on-event fish_postexec
    string match --quiet --regex '^brew (install|uninstall|remove|upgrade|reinstall)\b' -- $argv[1]
    or return

    brew bundle dump --force --global
    chezmoi add ~/.config/homebrew/Brewfile
end
