function brew --wraps brew --description "brew, with Brewfile refresh after package changes"
    command brew $argv
    set --local brew_status $status

    string match --quiet --regex '^(install|uninstall|remove|upgrade|reinstall)$' -- $argv[1]
    or return $brew_status

    command brew bundle dump --force --global
    chezmoi add ~/.config/homebrew/Brewfile

    return $brew_status
end
