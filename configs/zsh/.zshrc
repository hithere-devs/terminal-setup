export ANDROID_HOME="$HOME/Library/Android/sdk"
export JAVA_HOME="/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home"
export BUN_INSTALL="/home/kevinforrestconnors/.bun"
export NVM_DIR="$HOME/.nvm"
export ZSH="$HOME/.oh-my-zsh"

typeset -U path PATH
path=(
  /usr/local/bin
  "$BUN_INSTALL/bin"
  "$ANDROID_HOME/emulator"
  "$ANDROID_HOME/platform-tools"
  $path
)

ZSH_THEME=""
plugins=(git)

set_catppuccin_mocha_theme() {
  if [[ "$TERM_PROGRAM" == "Apple_Terminal" ]]; then
    printf '\e]50;SetProfile=catppuccin-mocha\a'
    return
  fi

  if [[ -n "$TMUX" ]]; then
    return
  fi

  local escape=$'\e]'
  local bel=$'\a'

  printf '%s10;#cdd6f4%s' "$escape" "$bel"
  printf '%s11;#1e1e2e%s' "$escape" "$bel"
  printf '%s12;#f5e0dc%s' "$escape" "$bel"
  printf '%s17;#313244%s' "$escape" "$bel"
  printf '%s19;#cdd6f4%s' "$escape" "$bel"

  local colors=(
    '#45475a' '#f38ba8' '#a6e3a1' '#f9e2af'
    '#89b4fa' '#f5c2e7' '#94e2d5' '#bac2de'
    '#585b70' '#f38ba8' '#a6e3a1' '#f9e2af'
    '#89b4fa' '#f5c2e7' '#94e2d5' '#a6adc8'
  )

  local index=0
  local color
  for color in "${colors[@]}"; do
    printf '%s4;%d;%s%s' "$escape" "$index" "$color" "$bel"
    ((index++))
  done
}

set_catppuccin_mocha_theme

source "$ZSH/oh-my-zsh.sh"
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

command -v starship >/dev/null 2>&1 && eval "$(starship init zsh)"
command -v atuin >/dev/null 2>&1 && eval "$(atuin init zsh --disable-up-arrow)"
command -v direnv >/dev/null 2>&1 && eval "$(direnv hook zsh)"

eval "$(fzf --zsh)"

export FZF_DEFAULT_COMMAND="fd --hidden --strip-cwd-prefix --exclude .git"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type=d --hidden --strip-cwd-prefix --exclude .git"

_fzf_compgen_path() {
  fd --hidden --exclude .git . "$1"
}

_fzf_compgen_dir() {
  fd --type=d --hidden --exclude .git . "$1"
}

show_file_or_dir_preview="if [ -d {} ]; then eza --tree --color=always {} | head -200; else bat -n --color=always --line-range :500 {}; fi"

export FZF_CTRL_T_OPTS="--preview '$show_file_or_dir_preview'"
export FZF_ALT_C_OPTS="--preview 'eza --tree --color=always {} | head -200'"

_fzf_comprun() {
  local command=$1
  shift

  case "$command" in
    cd) fzf --preview 'eza --tree --color=always {} | head -200' "$@" ;;
    export|unset) fzf --preview "eval 'echo ${}'" "$@" ;;
    ssh) fzf --preview 'dig {}' "$@" ;;
    *) fzf --preview "$show_file_or_dir_preview" "$@" ;;
  esac
}

eval "$(thefuck --alias)"
eval "$(zoxide init zsh)"

[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && . "/opt/homebrew/opt/nvm/nvm.sh"
[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && . "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"

alias cd="z"
alias ls="eza --color=always --long --git --icons=always --no-time --no-user"
alias lg="lazygit"
alias zj="zellij"
alias tl="tldr"
alias bt="btop"

command -v fastfetch >/dev/null 2>&1 && alias ff="fastfetch"

alias gco="git checkout"
alias gcb="git checkout -b"
alias gc="git commit"
alias gp="git push"
alias gcm="git commit -m"
alias gst="git status"
alias glg="git log --oneline"
alias gpull="git pull"
alias gadd="git add ."

alias dev="cd /Users/azhar/Development"
alias python="python3"
alias pip="pip3"

alias nd="npm run dev"
alias bd="bun dev"
