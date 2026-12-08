# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Path to your oh-my-zsh installation.
export ZSH="/usr/share/oh-my-zsh"

# Uncomment the following line if pasting URLs and other text is messed up.
DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to enable command auto-correction.
ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
COMPLETION_WAITING_DOTS="true"

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
[[ -z "${plugins[*]}" ]] && plugins=(git fzf extract)

source $ZSH/oh-my-zsh.sh

# User configuration

# - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -

# Ignore commands that start with spaces and duplicates.

export HISTCONTROL=ignoreboth

# - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -

# Don't add certain commands to the history file.

export HISTORY_IGNORE="(\&|[bf]g|c|clear|history|exit|q|pwd|* --help)"

# - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -

# Use custom `less` colors for `man` pages.

export LESS_TERMCAP_md="$(tput bold 2> /dev/null; tput setaf 2 2> /dev/null)"
export LESS_TERMCAP_me="$(tput sgr0 2> /dev/null)"

# - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -

# Make new shells get the history lines from all previous
# shells instead of the default "last window closed" history.

export PROMPT_COMMAND="history -a; $PROMPT_COMMAND"

# - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -

# =====================================================================
#  Aliases and functions
# =====================================================================

# Terminal
alias c='clear'
alias reload='exec zsh'                           # restart zsh with new .zshrc
alias zshrc="${EDITOR:-vim} ~/.zshrc"
alias kittyconf="${EDITOR:-vim} ~/.config/kitty/kitty.conf"
mdcd() { mkdir -p -- "$1" && cd -- "$1"; }

# Kittens
if [[ "$TERM" == "xterm-kitty" ]]; then
  alias icat='kitten icat'                        # inline image
  alias kdiff='kitten diff'                       # side-by-side diff
  alias kssh='kitten ssh'                         # ssh with terminfo kitty
  alias clip='kitten clipboard'                   # echo hi | clip
  alias clippaste='kitten clipboard --get-clipboard'
  alias kthemes='kitten themes'
  alias ktitle='kitten @ set-tab-title'           # ktitle "tab name"
fi

# Packages
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
alias update="$CONFIG_DIR/hypr/scripts/update.sh"
alias pacin='sudo pacman -S'
alias pacsearch='paru -Ss'
alias pacinfo='pacman -Qi'
alias rmpkg='paru -Rns'
alias orph='paru -Qdtq'
alias cleanup='paru -c'
alias cleanch="$CONFIG_DIR/hypr/scripts/cleanch.sh"
alias fixpacman='sudo rm /var/lib/pacman/db.lck'
alias rip='expac --timefmt="%Y-%m-%d %T" "%l\t%n %v" | sort | tail -200 | nl'
alias mirrors='sudo cachyos-rate-mirrors'

# Shorts
alias n='nvim'
alias v='vim'
alias y='yazi'

# Coreutils aliases
alias ls='lsd'
alias l='ls -lA'
alias la='ls -A'
alias lt='ls -A --tree'
alias fd='fd -H'
alias du='du -h'
alias gdux='sudo gdu -x /'
alias psfind='ps aux | rg -v rg | rg'
alias lg='lazygit'

# cat -> bat
if (( $+commands[bat] )); then
  alias cat='bat -pp'
fi

# System
alias jctl='journalctl -p 3 -xb'
alias ports='ss -tulpn'                           # Open ports
alias myip='curl -s ifconfig.me; echo'            # External IP
alias tb='nc termbin.com 9999'                    # cmd | tb -> link to output
alias unlockme='faillock --user $(whoami) --reset'

# Proxy
alias von='export ALL_PROXY=socks5h://127.0.0.1:2080; export HTTP_PROXY=http://127.0.0.1:2080; export http_proxy=http://127.0.0.1:2080; export HTTPS_PROXY=http://127.0.0.1:2080'
alias voff='unset ALL_PROXY; unset HTTP_PROXY; unset http_proxy; unset HTTPS_PROXY'

# Building
alias make='make -j$(nproc)'
alias ninja='ninja -j$(nproc)'

source /usr/share/zsh-theme-powerlevel10k/powerlevel10k.zsh-theme

# Fish-like syntax highlighting and autosuggestions
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# Use history substring search
source /usr/share/zsh/plugins/zsh-history-substring-search/zsh-history-substring-search.zsh

# pkgfile "command not found" handler
source /usr/share/doc/pkgfile/command-not-found.zsh

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

export FZF_BASE=/usr/share/fzf

export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$PATH:$HOME/.local/bin"

#source /opt/intel/oneapi/setvars.sh --config=$CONFIG_DIR/oneapi.txt > /dev/null 2>&1

github() {
    local target_dir="${1:-.}"

    if [ ! -d "$target_dir" ]; then
        echo "Ошибка: Директория '$target_dir' не существует."
        return 1
    fi

    (
        cd "$target_dir" 2>/dev/null || return 1

        if ! git rev-parse --is-inside-work-tree &>/dev/null; then
            echo "Ошибка: Директория '$(pwd)' не является Git-репозиторием."
            return 1
        fi

        local repo_url=$(git config --get remote.origin.url)

        if [ -z "$repo_url" ]; then
            echo "Ошибка: Удаленный репозиторий (origin) не настроен."
            return 1
        fi

        local web_url=$repo_url
        web_url=${web_url#git@}
        web_url=${web_url#https://}
        web_url=${web_url#http://}
        web_url=${web_url//:/\/}
        web_url=${web_url%.git}
        web_url="https://$web_url"

        echo "$web_url"

        xdg-open "$web_url" &>/dev/null
    )
}

# Zoxide
eval "$(zoxide init zsh)"
