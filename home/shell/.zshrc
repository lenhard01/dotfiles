# If you come from bash you might have to change your $PATH.
export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="lukerandall"

plugins=(git zsh-autosuggestions)

source $ZSH/oh-my-zsh.sh

export MANPATH="/usr/local/man:$MANPATH"

autoload -Uz add-zsh-hook
add-zsh-hook precmd _restore_cursor
_restore_cursor() {
  printf '\e[1 q'
}

# History
setopt SHARE_HISTORY
HISTSIZE=50000
SAVEHIST=50000
HISTFILE="$HOME/.zsh_history"
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt EXTENDED_HISTORY
setopt CORRECT

export LANG=en_US.UTF-8

# Editor
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='vim'
else
  export EDITOR='nvim'
fi

# Source your existing aliases
[[ -f ~/.aliases ]] && source ~/.aliases

# tmux auto-start
# if command -v tmux &>/dev/null && [ -n "$PS1" ] && [ -n "$DISPLAY" ] && \
#   [[ ! "$TERM" =~ screen ]] && [[ ! "$TERM" =~ tmux ]] && [ -z "$TMUX" ]; then
#   exec tmux new-session -A -s main
# fi

# PATH
export PATH="$HOME/scripts/neovim/bin:$PATH"
export PATH="$HOME/scripts/system/hypr:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$HOME/.local/opt/go/bin:$PATH"
export PATH="$HOME/go/bin:$PATH"


# envman
[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"

# uv
eval "$(uv generate-shell-completion zsh)"

# fnm
FNM_PATH="/home/lenhard/.local/share/fnm"
if [ -d "$FNM_PATH" ]; then
  export PATH="$FNM_PATH:$PATH"
  eval "$(fnm env --shell zsh)"
fi

# pnpm
export PNPM_HOME="/home/lenhard/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end
export PATH=$PATH:$HOME/.local/opt/go/bin
