# Disable greeting
set -g fish_greeting

fish_config theme choose catppuccin-mocha

# Editor
set -gx EDITOR nvim
set -gx VISUAL nvim

# Useful aliases
alias ls="eza --icons"
alias ll="eza -lah --icons"
alias la="eza -a --icons"

# Clear
alias c="clear"

function fish_prompt
    set_color #585b70
    echo -n (basename (pwd)) 
    set_color #bac2de
    echo " > "
end
