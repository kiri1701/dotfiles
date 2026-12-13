#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PACKAGES=(zsh ghostty nvim mise vscode)
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
DRY_RUN=0

case "${1:-}" in
"") ;;
--dry-run|-n) DRY_RUN=1 ;;
*) echo "usage: $0 [--dry-run]" >&2; exit 2 ;;
esac

run() {
  if [ "$DRY_RUN" -eq 1 ]; then
    echo "[dry-run] $*"
  else
    "$@"
  fi
}

if [ "$(uname -s)" != "Darwin" ]; then
  echo "This script supports macOS only." >&2
  exit 1
fi

# 1. Homebrew（Apple Silicon）
if [ ! -x /opt/homebrew/bin/brew ]; then
  if [ "$DRY_RUN" -eq 1 ]; then
    echo "[dry-run] install Homebrew"
  else
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi
fi
[ -x /opt/homebrew/bin/brew ] && eval "$(/opt/homebrew/bin/brew shellenv)"

# 2. パッケージ（失敗しても Stow へ進む）
if [ "$DRY_RUN" -eq 1 ]; then
  echo "[dry-run] brew bundle --file=$DOTFILES_DIR/Brewfile"
else
  if ! brew bundle --file="$DOTFILES_DIR/Brewfile"; then
    echo "warning: brew bundle failed; continuing with Stow. Fix Brewfile leftovers and re-run if needed." >&2
  fi
fi

# 3. 既存の実ファイル・旧リンクを退避
# Skip when target already is the expected Stow path (same device/inode via -ef).
# Do not require -L: Stow may directory-fold (e.g. ~/.config/ghostty -> package dir),
# so leaf paths look like regular files reached through a parent symlink.
# Broken links and non-equivalent paths (old flat layout) are backed up.
backup_if_conflict() {
  local target="$1"
  local expected="${2:-}"

  if [ ! -e "$target" ] && [ ! -L "$target" ]; then
    return 0
  fi

  if [ -n "$expected" ] && [ -e "$target" ] && [ -e "$expected" ] && [ "$target" -ef "$expected" ]; then
    return 0
  fi

  local backup="$BACKUP_DIR$target"
  echo "backup: $target -> $backup"
  run mkdir -p "$(dirname "$backup")"
  run mv "$target" "$backup"
}
backup_if_conflict "$HOME/.zshrc" "$DOTFILES_DIR/zsh/.zshrc"
backup_if_conflict "$HOME/.tmux.conf"
backup_if_conflict "$HOME/.config/nvim" "$DOTFILES_DIR/nvim/.config/nvim"
backup_if_conflict "$HOME/.config/ghostty/config.ghostty" "$DOTFILES_DIR/ghostty/.config/ghostty/config.ghostty"
backup_if_conflict "$HOME/.config/ghostty/config"
backup_if_conflict "$HOME/.config/mise/config.toml" "$DOTFILES_DIR/mise/.config/mise/config.toml"
CODE_USER="$HOME/Library/Application Support/Code/User"
VSCODE_USER="$DOTFILES_DIR/vscode/Library/Application Support/Code/User"
backup_if_conflict "$CODE_USER/settings.json" "$VSCODE_USER/settings.json"
backup_if_conflict "$CODE_USER/keybindings.json" "$VSCODE_USER/keybindings.json"

GHOSTTY_MAC="$HOME/Library/Application Support/com.mitchellh.ghostty"
if [ -f "$GHOSTTY_MAC/config.ghostty" ] || [ -f "$GHOSTTY_MAC/config" ]; then
  echo "warning: $GHOSTTY_MAC に Ghostty 設定があります。macOS 側の設定は ~/.config/ghostty より優先されます。"
fi

# 4. Stow
run mkdir -p "$HOME/.config"
cd "$DOTFILES_DIR"
if [ "$DRY_RUN" -eq 1 ]; then
  stow -n -v -t "$HOME" "${PACKAGES[@]}" || true
else
  stow -n -v -t "$HOME" "${PACKAGES[@]}"
  stow -v -t "$HOME" "${PACKAGES[@]}"
fi

# 5. mise
if command -v mise >/dev/null 2>&1 && [ -f "$HOME/.config/mise/config.toml" ]; then
  if [ "$DRY_RUN" -eq 1 ]; then
    echo "[dry-run] mise install"
  else
    mise install
  fi
fi

# 6. VS Code 拡張（言語サーバ。編集は Neovim）
if command -v code >/dev/null 2>&1 && [ -f "$DOTFILES_DIR/vscode-extensions.txt" ]; then
  while IFS= read -r ext || [ -n "$ext" ]; do
    case "$ext" in
      "" | \#*) continue ;;
    esac
    if [ "$DRY_RUN" -eq 1 ]; then
      echo "[dry-run] code --install-extension $ext"
    else
      code --install-extension "$ext"
    fi
  done < "$DOTFILES_DIR/vscode-extensions.txt"
fi

# 7. マシン固有ファイル
if [ ! -f "$HOME/.zshrc.local" ]; then
  echo "create: $HOME/.zshrc.local"
  run touch "$HOME/.zshrc.local"
fi

echo "done. Start a new shell, then open nvim once to install plugins via vim.pack."
