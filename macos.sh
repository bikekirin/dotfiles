#!/usr/bin/env bash
set -euo pipefail

# M4 Mac mini の macOS 本体設定を再現する。
# 値は 2026-12-20 に実機から読み取ったもの。未設定（初期値）の項目は書いていない。

echo "=== macOS 本体設定を適用します ==="

# Dock: 常に表示、小さめ、最近使ったアプリは出さない、拡大あり
defaults write com.apple.dock autohide -bool false
defaults write com.apple.dock tilesize -int 16
defaults write com.apple.dock show-recents -bool false
defaults write com.apple.dock magnification -bool true
defaults write com.apple.dock largesize -int 64

# ホットコーナー: 右上=Mission Control、左下=クイックメモ、右下=Launchpad
defaults write com.apple.dock wvous-tr-corner -int 2
defaults write com.apple.dock wvous-tr-modifier -int 0
defaults write com.apple.dock wvous-bl-corner -int 14
defaults write com.apple.dock wvous-bl-modifier -int 0
defaults write com.apple.dock wvous-br-corner -int 11
defaults write com.apple.dock wvous-br-modifier -int 0

# Finder: 隠しファイル・パスバー・ステータスバー表示、リスト表示
defaults write com.apple.finder AppleShowAllFiles -bool true
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"

# 外観と入力: ダークモード、スクロールは従来方向、タップでクリックはオフ
defaults write NSGlobalDomain AppleInterfaceStyle -string "Dark"
defaults write NSGlobalDomain com.apple.swipescrolldirection -bool false
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool true
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool true
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool false
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool false

# 反映のため Dock と Finder を再起動する
killall Dock || true
killall Finder || true

echo "=== 完了しました ==="
echo "スクロールの向きとタップでクリックは、ログアウト後に反映される場合があります。"
