# Created by newuser for 5.9.1
#
#
# ~/.zshrc
# 

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
# eza: ls con iconos (necesita una Nerd Font en la terminal)
if command -v eza >/dev/null; then
  alias ls='eza --icons=auto --group-directories-first'
  alias ll='eza -l --icons=auto --group-directories-first --git'
  alias la='eza -la --icons=auto --group-directories-first --git'
  alias tree='eza --tree --icons=auto'
fi
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '
# Prompt
#PROMPT='%F{cyan}%n@%m%f %F{blue}%~%f %# '
autoload -Uz vcs_info
setopt prompt_subst

zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:*' max-exports 3
# msg_0 = rama, msg_1 = nombre del repo, msg_2 = subcarpeta dentro del repo
zstyle ':vcs_info:git:*' formats ' %F{5} %20>…>%b%<<%f' '%r' '%S'
zstyle ':vcs_info:git:*' actionformats ' %F{5} %20>…>%b%<<|%a%f' '%r' '%S'

# Ruta corta: en git -> repo/s/u/actual ; fuera -> ~/D/c/actual (estilo fish)
_prompt_path() {
  local p first=1
  if [[ -n $vcs_info_msg_1_ ]]; then
    p=$vcs_info_msg_1_/$vcs_info_msg_2_; p=${p%/.}
    first=2  # el nombre del repo se muestra completo
  else
    p=${(%):-%~}
  fi
  local -a parts=("${(@s:/:)p}")
  local i
  for (( i = first; i < ${#parts}; i++ )); do
    [[ ${parts[i]} == .* ]] && parts[i]=${parts[i][1,2]} || parts[i]=${parts[i][1]}
  done
  p=${(j:/:)parts}
  _PROMPT_PATH=${p//\%/%%}
}
precmd() { vcs_info; _prompt_path }

PROMPT='%F{8}${_PROMPT_PATH}%f${vcs_info_msg_0_} %(?.%F{2}.%F{1})❯%f '
RPROMPT='%F{8}%*%f %F{9}%f 󰣇 '

fastfetch --kitty-direct ~/.config/fastfetch/logo.png


alias fastfetch="clear && fastfetch --logo ~/.config/fastfetch/logo.png --logo-type kitty"
# History
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_DUPS
setopt SHARE_HISTORY


export EDITOR="nvim"
export VISUAL="nvim"
export PATH="$HOME/.local/bin:$PATH"

eval "$(fnm env --use-on-cd)"
export PATH="$HOME/.cargo/bin:$PATH"
