# Homebrew（Apple Silicon）
[ -x /opt/homebrew/bin/brew ] && eval "$(/opt/homebrew/bin/brew shellenv)"

# zinit（なければインストール）
ZINIT_HOME="$HOME/.local/share/zinit/zinit.git"
if [[ ! -f "$ZINIT_HOME/zinit.zsh" ]]; then
  mkdir -p "$(dirname "$ZINIT_HOME")"
  git clone https://github.com/zdharma-continuum/zinit "$ZINIT_HOME"
fi
source "$ZINIT_HOME/zinit.zsh"

# プラグイン
zinit snippet OMZL::git.zsh
zinit snippet OMZP::git
zinit ice pick"async.zsh" src"pure.zsh"
zinit light sindresorhus/pure
zinit light zsh-users/zsh-autosuggestions
zinit light zdharma-continuum/fast-syntax-highlighting
zinit light supercrabtree/k

# mise（言語ランタイム）
if command -v mise >/dev/null 2>&1; then
  eval "$(mise activate zsh)"
fi

# fzf（キーバインドと補完）
command -v fzf >/dev/null && source <(fzf --zsh)

# Ctrl-x b: 移動履歴 / Ctrl-x r: コマンド履歴 / Ctrl-x Ctrl-b: ブランチ切替 / Ctrl-x g: ghq のリポジトリ
autoload -Uz chpwd_recent_dirs cdr add-zsh-hook
add-zsh-hook chpwd chpwd_recent_dirs

_fzf_cdr() {
  local dir
  dir="$(cdr -l | awk '{ $1=""; sub(/^ /, ""); print }' | fzf)" && cd "${dir}"
  zle reset-prompt
}
_fzf_history() {
  local cmd
  cmd="$(fc -rl 1 | awk '{$1=""; sub(/^ /, ""); print}' | awk '!seen[$0]++' | fzf)" && LBUFFER="$cmd"
  zle reset-prompt
}
_fzf_branch() {
  local branch
  branch="$(git branch --all | sed 's/^[* ]*//' | fzf)" && git switch "${branch#remotes/origin/}"
  zle reset-prompt
}
_fzf_ghq() {
  local repo
  repo="$(ghq list | fzf)" && cd "$(ghq root)/$repo"
  zle reset-prompt
}
zle -N _fzf_cdr;     bindkey '^xb' _fzf_cdr
zle -N _fzf_history; bindkey '^xr' _fzf_history
zle -N _fzf_branch;  bindkey '^x^b' _fzf_branch
zle -N _fzf_ghq;     bindkey '^xg' _fzf_ghq
bindkey -e

# エディタ
export EDITOR='nvim'
export VISUAL='nvim'

# エイリアス
alias gb='git branch'
alias gc='git checkout'
alias gct='git commit'
alias ga='git add'
alias gd='git diff'
alias gl='git log'
alias gcm='git commit -m'
alias gpom='git push origin main'
alias vcd='code "$(ghq root)/$(ghq list | fzf)"'
alias gcd='cd "$(ghq root)/$(ghq list | fzf)"'
alias repo='cd "$HOME/Repos/$(ls "$HOME/Repos/" | fzf)"'
alias vim='nvim'
alias kc='kubectl'

# マシン固有の設定（PATH など）。リポジトリには含めない
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"
