if status is-interactive
    bind \cH backward-kill-word
    abbr -a vi nvim
    abbr -a vi-swap "cd $HOME/.local/state/nvim/swap/"

    if type -q fzf
        fzf --fish | source
    end
end

set fish_greeting

set -x XDG_CACHE_HOME $HOME/.cache
set -x XDG_CONFIG_HOME $HOME/.config
set -x XDG_DATA_HOME $HOME/.local/share
set -x XDG_STATE_HOME $HOME/.local/state
set -x XDG_PICTURES_DIR $HOME/Pictures
set -x XDG_DOCUMENTS_DIR $HOME/Documents
set -x GRIM_DEFAULT_DIR $XDG_PICTURES_DIR/Screenshots

# Cargo / Rustup
set -x CARGO_HOME $XDG_DATA_HOME/cargo
set -x RUSTUP_HOME $XDG_DATA_HOME/rustup

fish_add_path $HOME/.local/bin \
    $XDG_DATA_HOME/cargo/bin \
    $HOME/.local/share/nvim/mason/bin \
    $HOME/.local/share/bob/nvim-bin \
    /var/lib/flatpak/exports/bin
set -x NPM_CONFIG_USERCONFIG $XDG_CONFIG_HOME/npm/npmrc
# Dotnet
set -x DOTNET_CLI_HOME $XDG_DATA_HOME/dotnet

if type -q nvim &>/dev/null
    set -x EDITOR nvim
    set -x VISUAL nvim
    set -x SUDO_EDITOR $HOME/.local/share/bob/nvim-bin/nvim
else
    set -x EDITOR vim
    set -x VISUAL vim
    set -x SUDO_EDITOR vim
end

set -x TERMINAL kitty
set -x TERMINAL_PROG kitty
set -x BROWSER firefox
set -gx FZF_DEFAULT_COMMAND "rg --files --hidden --follow --glob '!.git'"
set -gx FZF_DEFAULT_OPTS '--min-height=30 --layout=reverse --cycle --info=inline --no-scrollbar
--preview-window \'right,50%,border-left,<50(down,40%,border-top)\'
--preview \'bat --style=numbers --color=always --line-range :500 {}\'
--bind=alt-k:first
--bind=alt-j:last
--bind=alt-h:toggle-preview
--bind=alt-u:preview-half-page-up 
--bind=alt-d:preview-half-page-down'
# Ctrl-R history picker settings
set -gx FZF_CTRL_R_OPTS "--no-sort --border --preview='' --preview-window=hidden"

if status is-interactive; and type -q zoxide
    zoxide init fish | source
end
