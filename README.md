# 系統套件更新檢查工具

一系列用於檢查和更新各種套件管理器中過期套件的 shell 腳本工具。

## 功能

- 🔍 檢查過期套件並提供互動式更新選項
- 🌏 中文介面，使用體驗友好  
- ✅ 自動檢測系統環境和套件管理器可用性
- 💡 提供實用的使用提示和指令建議

## 包含的腳本

### check-npm-outdated.sh
檢查全域過期的 npm 套件並提供更新選項。

**功能：**
- 檢測 npm 是否已安裝
- 列出所有過期的全域 npm 套件
- 提供一鍵更新所有過期套件的選項

**使用方式：**
```bash
./check-npm-outdated.sh
```

### check-brew-outdated.sh  
檢查過期的 Homebrew 套件並提供更新選項。

**功能：**
- 自動更新 Homebrew 套件庫
- 列出所有過期的套件和總數統計
- 提供批量更新選項
- 自動清理舊版本檔案

**使用方式：**
```bash
./check-brew-outdated.sh
```

### check-apt-outdated.sh
檢查過期的 apt 套件並提供更新選項（適用於 Debian/Ubuntu 系統）。

**功能：**
- 更新套件庫索引
- 列出所有可升級的套件
- 特別標示安全更新
- 提供系統升級選項
- 自動清理不需要的套件

**使用方式：**
```bash
./check-apt-outdated.sh
```

## 系統需求

- **npm script**: 需要安裝 Node.js 和 npm
- **Homebrew script**: 需要安裝 Homebrew (macOS/Linux)  
- **apt script**: 適用於 Debian/Ubuntu 系統

## 安裝

1. Clone 此專案：
```bash
git clone <repository-url>
cd tools
```

2. 賦予腳本執行權限：
```bash
chmod +x *.sh
```

## 使用建議

- 定期執行這些腳本以保持系統套件為最新版本
- 特別注意安全更新，建議優先安裝
- 在更新前可先備份重要資料
- 對於生產環境，建議先在測試環境驗證更新

## 注意事項

- apt 腳本的某些操作需要 sudo 權限
- 更新套件可能影響系統穩定性，請謹慎操作
- 建議在網路連線穩定的環境下執行

## License

MIT