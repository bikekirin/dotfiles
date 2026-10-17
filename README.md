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

### 3. このリポジトリを取得
```zsh
git clone https://github.com/bikekirin/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

### 4. Brewfile を使って一括インストール
```zsh
brew bundle
```

これで、保存されているアプリや開発ツールをまとめてインストールできます。

---

## 注意事項
- `brew bundle dump --force` を実行すると、既存の [Brewfile](Brewfile) が上書きされます。
- そのため、コミット前に `git status` で変更内容を確認するのがおすすめです。
- もしローカル環境に不要な変更がある場合は、事前に確認してから更新してください。

---

## まとめ
このリポジトリを使うことで、Mac のソフトウェア環境を Git 管理し、環境の再現やバックアップを簡単に行えます。
日常の更新と新しい Mac への復元が、コマンド一発で行えるようになります。
