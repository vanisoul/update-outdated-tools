#!/bin/bash

# Check for outdated Homebrew packages and prompt for updates

echo "檢查過期的 Homebrew 套件..."
echo "================================"

# Check if Homebrew is installed
if ! command -v brew &> /dev/null; then
    echo "❌ Homebrew 未安裝"
    exit 1
fi

echo "正在更新 Homebrew 套件庫..."
brew update

# Check for outdated packages
outdated=$(brew outdated)

if [ -z "$outdated" ]; then
    echo "✅ 所有 Homebrew 套件都是最新版本"
    exit 0
fi

echo ""
echo "發現過期的套件:"
echo "$outdated"
echo ""

# Count outdated packages
count=$(echo "$outdated" | wc -l | tr -d ' ')
echo "總共有 $count 個套件需要更新"
echo ""

read -p "是否要更新所有過期的套件？ (y/N): " -n 1 -r
echo

if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "正在更新套件..."
    brew upgrade
    echo ""
    echo "正在清理舊版本..."
    brew cleanup
    echo "✅ 更新完成"
else
    echo "跳過更新"
    echo ""
    echo "提示: 您可以使用以下指令手動更新特定套件:"
    echo "brew upgrade <package-name>"
    echo ""
    echo "或使用以下指令更新所有套件:"
    echo "brew upgrade"
fi