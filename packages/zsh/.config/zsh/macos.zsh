# macOS-specific configurations

# Homebrew's shellenv is evaluated early in zshrc (before nvm/compinit)

# macOS-specific aliases
if command -v eza >/dev/null 2>&1; then
    # eza: icons require a Nerd Font in the terminal
    alias ls='eza --icons=auto --group-directories-first'
    alias la='eza -a --icons=auto --group-directories-first'
    alias l='eza -F --icons=auto --group-directories-first'
    alias ll='eza -l --icons=auto --group-directories-first --sort=size'
else
    alias ls='ls --color=auto'
    alias la='ls -A'
    alias l='ls -CF'
fi


# macOS-specific exports
export CLICOLOR=1
export LSCOLORS=ExFxBxDxCxegedabagacad

# macOS-specific functions
function finder() {
    open -a Finder "${1:-.}"
}

function trash() {
    command mv "$@" ~/.Trash
}

# macOS clipboard integration
alias pbcopy='pbcopy'
alias pbpaste='pbpaste'

# Add Go to PATH if GOPATH is set
[[ -n "$GOPATH" ]] && PATH=$GOPATH/bin:$PATH

# macOS Terminal.app integration
if [[ "$TERM_PROGRAM" == "Apple_Terminal" ]]; then
    # Enable Terminal.app's working directory tracking
    update_terminal_cwd() {
        printf '\e]7;%s\a' "file://$HOSTNAME${PWD// /%20}"
    }
    autoload add-zsh-hook
    add-zsh-hook chpwd update_terminal_cwd
    update_terminal_cwd
fi

