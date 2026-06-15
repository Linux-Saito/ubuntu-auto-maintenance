#!/bin/bash

LOG=/home/saito/update.log

echo "=== アップデート開始: $(date) ===" | tee -a "$LOG"

echo "--- パッケージ情報更新 ---" | tee -a "$LOG"
sudo apt update 2>&1 | tee -a "$LOG"

echo "--- システムアップデート ---" | tee -a "$LOG"
sudo apt upgrade -y 2>&1 | tee -a "$LOG"

echo "=== アップデート完了: $(date) ===" | tee -a "$LOG"
