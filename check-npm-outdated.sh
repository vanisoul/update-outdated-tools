#!/bin/bash

# Check for outdated global npm packages and prompt for updates

echo "檢查全域過期的 npm 套件..."
echo "================================"

# Check if npm is installed
if ! command -v npm &> /dev/null; then
    echo "❌ npm 未安裝"
    exit 1
fi

# Get outdated global packages
outdated=$(npm outdated -g --depth=0 2>/dev/null)

if [ -z "$outdated" ]; then
    echo "✅ 所有全域 npm 套件都是最新版本"
    exit 0
fi

echo "發現過期的全域套件:"
echo "$outdated"
echo ""

read -p "是否要更新所有過期的全域套件？ (y/N): " -n 1 -r
echo

if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "正在更新全域套件..."
    npm update -g
    echo "✅ 更新完成"
else
    echo "跳過更新"
fi