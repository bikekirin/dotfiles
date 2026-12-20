# dotfiles

このリポジトリは、macOS の開発環境を Homebrew で管理するための設定ファイルです。
主に [Brewfile](Brewfile) を使って、インストール済みアプリや開発ツールを簡単に記録・再現できます。

## 目的
- 新しいアプリを追加したときに変更を記録しやすくする
- Mac を買い替えたときに、同じ環境を簡単に復元できるようにする
- 使っているソフトウェアを Git で管理する

## 前提条件
この手順を実行する前に、次のものが用意されていることを確認してください。

- Homebrew がインストール済みであること
- Git が使える状態であること
- GitHub アカウントにログイン済みであること
- App Store にサインイン済みであること（`mas` のアプリを入れるため）

## 日々の運用方法
新しいアプリをインストールしたり、使わなくなったアプリをアンインストールしたときは、以下の手順で [Brewfile](Brewfile) を更新します。

```zsh
cd ~/dotfiles

# 現在の Homebrew の状態を Brewfile に反映する
brew bundle dump --force

# 変更を Git に保存
git status
git add Brewfile
git commit -m "Update Brewfile: アプリを追加"

# GitHub に反映
git push
```

### 補足
- `brew bundle dump --force` は、現在の Homebrew 環境を [Brewfile](Brewfile) に書き出します。
- `git add` と `git commit` で変更内容を保存します。
- `git push` で GitHub に反映します。

---

## 新しい Mac を買ったときの復元手順
数年後に新しい Mac を購入した場合でも、以下の手順を実行するだけで、ほぼ同じ環境を再現できます。

### 1. Homebrew をインストール
公式サイトの手順に従って Homebrew をインストールしてください。

### 2. Git を準備
ターミナルで次のコマンドを実行し、Git を使える状態にします。

```zsh
git --version
```

もし Git が未インストールの場合は、Apple のセットアップやインストール案内に従って準備してください。

### 3. Git の身元設定と GitHub 認証、このリポジトリの取得
このリポジトリは private なので、先に認証を用意します。
```zsh
git config --global user.name "bikekirin"
git config --global user.email "自分のメールアドレス"
brew install gh
gh auth login
gh repo clone bikekirin/dotfiles ~/dotfiles
cd ~/dotfiles
```

### 4. Brewfile を使って一括インストール
```zsh
brew bundle
```

これで、保存されているアプリや開発ツールをまとめてインストールできます。

### 5. Oh My Zsh とプラグイン、tmux プラグインの準備
`.zshrc` は Oh My Zsh を読み込むので、先に入れておきます。`--keep-zshrc` で既存の `.zshrc` は上書きされません。
```zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended --keep-zshrc
git clone https://github.com/MichaelAquilina/zsh-you-should-use.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/you-should-use
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```
tmux のプラグイン（天気表示）は、tmux 起動後に prefix（`Ctrl+q`）→ `I` で入ります。

### 6. 設定ファイルの同期
ホーム直下の設定ファイル（`.zshrc`, `.zprofile`, `.tmux.conf`）と `.config` の各アプリ設定をシンボリックリンクで反映します。

```zsh
bash ./sync.sh
```

既存の設定がある場合は自動的に `.backup_<日時>` として退避された上で、安全にリンクされます。

### 7. Karabiner-Elements の権限許可
Karabiner-Elements は初回起動時に、システム設定でドライバ拡張と入力監視の許可が必要です。画面の案内に従って許可してください。

### 8. macOS 本体設定の適用
Dock、Finder、ダークモード、スクロールの向きなどの本体設定を適用します。
```zsh
bash ./macos.sh
```
電源まわり（`pmset`）は管理者権限が要るので、このスクリプトには入れていません。実機の値は AC 電源で displaysleep 10 分、disksleep 10 分、sleep 1 分、powernap 有効、womp 有効でした。必要なら `sudo pmset -c displaysleep 10 disksleep 10 sleep 1 powernap 1 womp 1` で再現できます。

---

## 設定ファイルの同期

ホーム直下の `.zshrc`、`.zprofile`、`.tmux.conf` と、リポジトリ内の `.config/` ディレクトリで管理されている設定は、付属の `sync.sh` スクリプトで同期（シンボリックリンク）できます。

```zsh
# 同期を実行
cd ~/dotfiles
bash ./sync.sh
```

### 管理対象
- `alacritty`: ターミナル設定・テーマ
- `geany`: エディタ・言語定義設定
- `karabiner`: キーリマップ設定 (`karabiner.json`)
- `nvim`: Neovim設定・lazy.nvim プラグイン構成
- `wezterm`: ターミナル・キーバインド設定

※ 認証情報（GitHub Copilotのトークン等）や作業履歴・ログ・バックアップファイルは `.gitignore` によりGit管理から除外されています。

---

## Neovim の設定・プラグイン管理 (lazy.nvim)

Neovim のプラグインマネージャーには **lazy.nvim** を使用しています。
設定ファイルは `~/.config/nvim/` に配置され、プラグインは `lua/plugins/` ディレクトリ配下にモジュール分割して管理しています。

### ディレクトリ構成

```text
~/.config/nvim/
├── init.lua                  # 基本設定・LSP設定・lazy.nvim の読み込み
└── lua/
    └── plugins/              # プラグイン設定モジュール（自動ロード）
        ├── colorscheme.lua   # カラースキーム（tokyonight.nvim）
        ├── neo-tree.lua      # ファイラー（neo-tree.nvim）
        ├── copilot.lua       # AI補完・チャット（copilot.vim, CopilotChat.nvim）
        ├── cmp.lua           # 自動補完エンジン（nvim-cmp）
        └── lsp.lua           # LSPクライアント設定（nvim-lspconfig）
```

### モジュール分割の仕組み
`init.lua` 内で `lazy.nvim` のインポート先として `plugins` を指定することで、`lua/plugins/` 配下の `.lua` ファイルが自動的に読み込まれます。

```lua
-- プラグイン設定（lua/plugins/ 配下のモジュールを自動ロード）
require("lazy").setup({
  { import = "plugins" },
})
```

### 新しいプラグインの追加手順
`~/.config/nvim/lua/plugins/` ディレクトリ内に新しい `.lua` ファイルを作成し、プラグインスペックを `return` します。

#### 1. 単一のプラグインを追加する場合（例: `lua/plugins/telescope.lua`）
```lua
return {
  "nvim-telescope/telescope.nvim",
  tag = "0.1.8",
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "ファイル検索" },
  },
}
```

#### 2. 関連する複数のプラグインをまとめる場合（例: `lua/plugins/copilot.lua`）
配列テーブル形式で記述することで、1つのファイルに複数のプラグインをまとめて管理できます。

```lua
return {
  {
    "github/copilot.vim",
    lazy = false,
  },
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    dependencies = { { "nvim-lua/plenary.nvim", branch = "master" } },
    -- その他の設定...
  },
}
```

---

## 注意事項
- `brew bundle dump --force` を実行すると、既存の [Brewfile](Brewfile) が上書きされます。使っていないので外したもの（starship、zoxide、fzf、pyenv、zsh-autosuggestions、zsh-syntax-highlighting）も、Mac 本体に残っていると dump で戻ってくるので、先に `brew uninstall` しておいてください。
- そのため、コミット前に `git status` で変更内容を確認するのがおすすめです。
- もしローカル環境に不要な変更がある場合は、事前に確認してから更新してください。

---

## まとめ
このリポジトリを使うことで、Mac のソフトウェア環境を Git 管理し、環境の再現やバックアップを簡単に行えます。
日常の更新と新しい Mac への復元が、コマンド一発で行えるようになります。
