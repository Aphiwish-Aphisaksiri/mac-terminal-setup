# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Ensure Homebrew is on PATH (harmless if already set by the system).
# Works for both Apple Silicon (/opt/homebrew) and Intel (/usr/local).
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi
BREW_PREFIX="$(brew --prefix 2>/dev/null || echo /opt/homebrew)"

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Theme is empty: Powerlevel10k is loaded separately (via Homebrew) at the bottom.
ZSH_THEME=""

# Which plugins would you like to load?
# NOTE: zsh-autosuggestions & zsh-syntax-highlighting are loaded from
# Homebrew at the bottom of this file so they always use the latest version.
plugins=(
  git
  docker
  docker-compose
  golang
  fzf
)

source $ZSH/oh-my-zsh.sh

# ============================================================
#  Smart-terminal enhancements
# ============================================================

# ---- History: bigger, smarter, shared across sessions -------
HISTSIZE=50000
SAVEHIST=50000
setopt HIST_IGNORE_ALL_DUPS      # no duplicate entries
setopt HIST_IGNORE_SPACE         # ignore commands starting with a space
setopt HIST_REDUCE_BLANKS        # trim superfluous blanks
setopt SHARE_HISTORY             # share history between all sessions
setopt INC_APPEND_HISTORY        # write immediately, not on shell exit

# ---- Completion & navigation --------------------------------
setopt AUTO_CD                   # type a dir name to cd into it
zstyle ':completion:*' menu select                          # arrow-key menu on TAB
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'   # case-insensitive

# ---- zsh-autosuggestions (fish-style ghost text) ------------
#   Press → (right arrow) or End to accept the suggestion.
#   Ctrl+Space accepts it too.
source "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
bindkey '^ ' autosuggest-accept

# ---- fzf fuzzy finder ---------------------------------------
#   Ctrl+R → fuzzy history search
#   Ctrl+T → fuzzy file picker
#   Alt+C  → fuzzy cd into a subdirectory
source <(fzf --zsh)

# ---- Handy aliases ------------------------------------------
alias ll='ls -lah'
alias gs='git status'
alias gl='git log --oneline --graph --decorate --all'
alias ..='cd ..'
alias ...='cd ../..'

# ============================================================
#  zsh-syntax-highlighting  — MUST be sourced LAST (before p10k)
# ============================================================
source "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"

# ============================================================
#  Powerlevel10k prompt theme
# ============================================================
source "$BREW_PREFIX/share/powerlevel10k/powerlevel10k.zsh-theme"

# To customize the prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh
