#!/bin/bash

# Check for outdated apt packages and prompt for updates

echo "檢查過期的 apt 套件..."
echo "================================"

# Check if apt is available (Linux systems)
if ! command -v apt &> /dev/null; then
    echo "❌ apt 不可用 (此腳本僅適用於 Debian/Ubuntu 系統)"
    exit 1
fi

# Check if running with sufficient privileges for some operations
if [ "$EUID" -ne 0 ]; then
    echo "⚠️  注意: 某些操作可能需要 sudo 權限"
    echo ""
fi

echo "正在更新套件庫..."
sudo apt update

# Check for upgradable packages
upgradable=$(apt list --upgradable 2>/dev/null | grep -v "WARNING")

if [ -z "$upgradable" ] || [ "$(echo "$upgradable" | wc -l)" -eq 1 ]; then
    echo "✅ 所有 apt 套件都是最新版本"
    exit 0
fi

echo ""
echo "發現可升級的套件:"
echo "$upgradable"
echo ""

# Count upgradable packages (subtract 1 for header line)
count=$(($(echo "$upgradable" | wc -l) - 1))
echo "總共有 $count 個套件可以升級"
echo ""

# Show security updates if any
security_updates=$(echo $upgradable | grep -i security | wc -l)
if [ "$security_updates" -gt 0 ]; then
    echo "⚠️  其中包含 $security_updates 個安全更新"
    echo ""
fi

read -p "是否要升級所有可升級的套件？ (y/N): " -n 1 -r
echo

if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "正在升級套件..."
    sudo apt upgrade -y
    echo ""
    echo "正在清理不需要的套件..."
    sudo apt autoremove -y
    sudo apt autoclean
    echo "✅ 升級完成"
else
    echo "跳過升級"
    echo ""
    echo "提示: 您可以使用以下指令:"
    echo "sudo apt upgrade                    # 升級所有套件"
    echo "sudo apt upgrade <package-name>     # 升級特定套件"
    echo "sudo apt dist-upgrade               # 升級系統 (包含核心套件)"
    echo ""
    if [ "$security_updates" -gt 0 ]; then
        echo "⚠️  建議盡快安裝安全更新!"
    fi
fi