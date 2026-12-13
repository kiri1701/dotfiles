# kiri1701/dotfiles

macOS Apple Silicon 向けの設定。GNU Stow で `$HOME` にシンボリックリンクし、Homebrew で CLI/GUI、mise で言語ランタイムを管理する。

## 構成

| パス | 内容 |
| --- | --- |
| `install.sh` | 冪等なセットアップ（Homebrew → Brewfile → 退避 → Stow → mise） |
| `Brewfile` | Homebrew CLI / cask |
| `zsh/` | `.zshrc`（zinit / pure / fzf / mise） |
| `ghostty/` | Ghostty（Catppuccin Mocha） |
| `nvim/` | Neovim 0.13 + `vim.pack`（Lua） |
| `mise/` | mise `config.toml`（tools はコメントアウト） |

Stow 対象パッケージ: `zsh` `ghostty` `nvim` `mise`。ルートの README / install.sh / Brewfile / .gitignore は Stow しない。

## セットアップ

```bash
git clone https://github.com/kiri1701/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh          # 本番
./install.sh --dry-run  # 確認のみ
```

初回は新しいシェルを開き、`nvim` を一度起動して `vim.pack` がプラグインを入れるのを待つ。

## マシン固有

リポジトリには含めない。`install.sh` が無い場合は空の `~/.zshrc.local` を作成する。

### `~/.zshrc.local` の例（旧 PATH 群）

```zsh
# 必要ならマシン固有の PATH / 環境変数を書く
# export PATH="$PATH:$HOME/Development/flutter/bin"
# export PATH="/Library/TeX/texbin:$PATH"
# export PGDATA=/opt/homebrew/var/postgres
```

### Ghostty

`~/.config/ghostty/local.ghostty`（任意）。`config.ghostty` から `config-file = ?local.ghostty` で読み込む。

### mise

`~/.config/mise/config.local.toml`（任意）。本体の tools はコメントのまま。有効化したいランタイムは `mise/.config/mise/config.toml` か local 側で指定する。

## Neovim プラグイン更新

```vim
:packupdate
```

ロックファイル `nvim/.config/nvim/nvim-pack-lock.json` をコミットしてマシン間で揃える。

## 解除

```bash
cd ~/dotfiles
stow -D -t "$HOME" zsh ghostty nvim mise
```
