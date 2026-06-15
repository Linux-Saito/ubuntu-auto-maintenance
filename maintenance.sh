#!/bin/bash

LOG=/home/saito/maintenance.log

# 先月のログを削除して新しいログを作成
rm -f "$LOG"

echo "=== メンテナンス開始: $(date) ===" | tee -a "$LOG"

echo "--- APTキャッシュ削除 ---" | tee -a "$LOG"
sudo apt clean 2>&1 | tee -a "$LOG"

echo "--- 不要パッケージ削除 ---" | tee -a "$LOG"
sudo apt autoremove -y 2>&1 | tee -a "$LOG"

echo "--- システムアップデート ---" | tee -a "$LOG"
sudo apt update 2>&1 | tee -a "$LOG"
sudo apt upgrade -y 2>&1 | tee -a "$LOG"

echo "--- Snap古いバージョン削除 ---" | tee -a "$LOG"
snap list --all | awk '/disabled/{print $1, $3}' | while read name rev; do sudo snap remove "$name" --revision="$rev"; done 2>&1 | tee -a "$LOG"

echo "--- 古いログファイル削除 ---" | tee -a "$LOG"
sudo find /var/log -name "*.log" -mtime +30 -delete 2>&1 | tee -a "$LOG"
sudo find /var/log -name "*.gz" -mtime +30 -delete 2>&1 | tee -a "$LOG"

echo "--- 現在の容量 ---" | tee -a "$LOG"
df -h / | tee -a "$LOG"

echo "=== メンテナンス完了: $(date) ===" | tee -a "$LOG"
