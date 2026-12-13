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
| `vscode/` | VS Code の `settings.json` / `keybindings.json` |
| `vscode-extensions.txt` | 言語用拡張の ID（Stow しない） |

Stow 対象パッケージ: `zsh` `ghostty` `nvim` `mise` `vscode`。ルートの README / install.sh / Brewfile / .gitignore / `vscode-extensions.txt` は Stow しない。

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

## VS Code

編集は Neovim（拡張 `vscode-neovim`、実行ファイル `/opt/homebrew/bin/nvim`）。VS Code 上では `vim.g.vscode` になり、`lua/config/vscode.lua` のキーマップだけを読む。プラグインと Neovim 側 LSP は起動しない。

| 言語 | VS Code 側 |
| --- | --- |
| Python | ty（補完・診断）+ Ruff（fix / import / format） |
| TypeScript / React | 組み込み tsserver + oxlint / oxfmt（`oxc.oxc-vscode`） |
| Go | Go 拡張（gopls） |
| Rust | rust-analyzer（`cargo check`） |

保存時のフォーマットはしない。整形は `<leader>F`。保存時に走るのは Ruff の fix と import、oxlint の fix、gopls の import 整理。

ターミナルの Neovim はこれまで通り `lua_ls` と `pyright`。`jj` で insert を抜け、`j`/`k` は表示行移動、`gd` / `K` / `<leader>F` は VS Code の定義ジャンプ・ホバー・フォーマットに渡す。

## 解除

```bash
cd ~/dotfiles
stow -D -t "$HOME" zsh ghostty nvim mise vscode
```
