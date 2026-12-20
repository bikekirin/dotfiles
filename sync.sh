#!/usr/bin/env bash
set -euo pipefail

# スクリプトの配置ディレクトリ（dotfilesルート）を取得
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_SRC_DIR="${DOTFILES_DIR}/.config"
TARGET_DIR="${HOME}/.config"

# 1つのファイル/ディレクトリをシンボリックリンクする。
# 既存のものがあれば .backup_<日時> に退避する。
link_item() {
  local item_path="$1"
  local dest="$2"
  local item_name
  item_name="$(basename "${item_path}")"

  # すでに正しいシンボリックリンクが貼られているかチェック
  if [ -L "${dest}" ] && [ "$(readlink "${dest}")" = "${item_path}" ]; then
    echo "[OK]     ${item_name} (すでにリンク済み)"
    return
  fi

  # すでにファイルまたはディレクトリが存在する場合（シンボリックリンクでない、またはリンク先が異なる）
  if [ -e "${dest}" ] || [ -L "${dest}" ]; then
    local backup_path="${dest}.backup_$(date +%Y%m%d_%H%M%S)"
    echo "[BACKUP] 既存の ${dest} を ${backup_path} に退避します"
    mv "${dest}" "${backup_path}"
  fi

  # シンボリックリンクを作成
  ln -s "${item_path}" "${dest}"
  echo "[LINK]   ${item_name} -> ${dest}"
}

echo "=== ホーム直下の設定ファイルの同期を開始します ==="
for item_name in .zshrc .zprofile .tmux.conf; do
  link_item "${DOTFILES_DIR}/${item_name}" "${HOME}/${item_name}"
done
echo ""

echo "=== .config の同期を開始します ==="
echo "同期元: ${CONFIG_SRC_DIR}"
echo "同期先: ${TARGET_DIR}"
echo ""

# ~/.config ディレクトリが存在しない場合は作成
if [ ! -d "${TARGET_DIR}" ]; then
  mkdir -p "${TARGET_DIR}"
  echo "作成: ${TARGET_DIR}"
fi

# dotfiles/.config 配下の各ディレクトリ/ファイルを処理
for item_path in "${CONFIG_SRC_DIR}"/*; do
  [ -e "${item_path}" ] || continue
  link_item "${item_path}" "${TARGET_DIR}/$(basename "${item_path}")"
done

echo ""
echo "=== 同期が完了しました ==="
