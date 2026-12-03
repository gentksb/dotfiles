# ~/.zshrc: executed by zsh for interactive shells.

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# ============================================================
# Homebrew - must be loaded early for PATH setup
# ============================================================
if [ -f "/opt/homebrew/bin/brew" ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [ -f "/usr/local/bin/brew" ]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# ============================================================
# Zsh-specific options
# ============================================================

# History settings
HISTFILE=~/.zsh_history
HISTSIZE=1000
SAVEHIST=2000
setopt HIST_IGNORE_DUPS       # Don't record duplicate entries
setopt HIST_IGNORE_SPACE      # Don't record entries starting with space
setopt APPEND_HISTORY         # Append to history file
setopt SHARE_HISTORY          # Share history between sessions

# Directory options
setopt AUTO_CD                # cd by typing directory name
setopt AUTO_PUSHD             # Push directories onto stack
setopt PUSHD_IGNORE_DUPS      # Don't push duplicates

# Completion options
setopt COMPLETE_IN_WORD       # Complete from cursor position
setopt ALWAYS_TO_END          # Move cursor to end after completion

# Other useful options
setopt INTERACTIVE_COMMENTS   # Allow comments in interactive shell
setopt NO_BEEP                # Disable beep

# ============================================================
# Completion system
# ============================================================
autoload -Uz compinit
compinit

# Case-insensitive completion
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# ============================================================
# Prompt (Codespaces-style theme)
# ============================================================
autoload -Uz vcs_info
precmd() { vcs_info }
setopt PROMPT_SUBST

# Git info format
zstyle ':vcs_info:git:*' formats '(%F{red}%b%f) '
zstyle ':vcs_info:*' enable git

# Build prompt
if [ -n "${GITHUB_USER}" ]; then
  PROMPT='%F{green}@${GITHUB_USER}%f %(?..%F{red})➜%f %F{blue}%~%f ${vcs_info_msg_0_}%# '
else
  PROMPT='%F{green}%n%f %(?..%F{red})➜%f %F{blue}%~%f ${vcs_info_msg_0_}%# '
fi

# ============================================================
# Color and aliases
# ============================================================
export CLICOLOR=1
export LSCOLORS=GxFxCxDxBxegedabagaced

alias ls='ls -G'
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'

alias restart='exec $SHELL -l'

# ============================================================
# Tool integrations
# ============================================================

# direnv
if command -v direnv &> /dev/null; then
  eval "$(direnv hook zsh)"
fi

# fzf
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# uv (Python package manager)
if command -v uv &> /dev/null; then
  eval "$(uv generate-shell-completion zsh)"
fi

# ============================================================
# Load local settings (not tracked in git)
# ============================================================
[ -f ~/.zshrc.local ] && source ~/.zshrc.local

# for Claude code Path completion
export PATH="$HOME/.local/bin:$PATH"

# pnpm
export PNPM_HOME="/Users/gen/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

# bun completions
[ -s "/Users/gen/.bun/_bun" ] && source "/Users/gen/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
