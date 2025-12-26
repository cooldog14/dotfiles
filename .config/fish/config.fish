if status is-interactive
    # Commands to run in interactive sessions can go here
    [ -f ~/.config/nnn_theme.fish ] && source ~/.config/nnn_theme.fish
end
set -gx PATH $HOME/.local/bin $PATH
set -gx EDITOR vim
set -gx VISUAL vim
set -gx TERMINAL kitty


