# VoyageFlow - 手機網頁版快速指南

## 🚀 快速開始

### 1. 安裝 Flutter（如尚未安裝）
```bash
# 下載並安裝 Flutter SDK
# Windows: https://docs.flutter.dev/get-started/install/windows
# 驗證安裝
flutter doctor
```

### 2. 安裝專案依賴
```bash
cd c:\Users\eric1\Documents\Project
flutter pub get
```

### 3. 運行開發模式

**選項 A: 在電腦瀏覽器運行**
```bash
flutter run -d chrome
```

**選項 B: 在手機瀏覽器測試（推薦）**
```bash
# 啟動 web 服務器
flutter run -d web-server --web-port=8080 --web-hostname=0.0.0.0

# 然後在手機瀏覽器輸入：
# http://你的電腦IP位址:8080
```

### 4. 編譯生產版本
```bash
flutter build web
```

編譯後的文件在 `build/web/` 資料夾中。

## 📱 在手機上測試

### 方法 1: 本地網絡測試
1. 確保電腦和手機在同一 WiFi 網絡
2. 查詢電腦 IP 位址：
   - Windows: `ipconfig` 
   - 找到 IPv4 位址（例如：192.168.1.100）
3. 運行：`flutter run -d web-server --web-port=8080 --web-hostname=0.0.0.0`
4. 在手機瀏覽器開啟：`http://192.168.1.100:8080`

### 方法 2: 部署到網路（推薦）

#### Firebase Hosting（免費 + 簡單）
```bash
# 1. 安裝 Firebase CLI
npm install -g firebase-tools

# 2. 登入 Firebase
firebase login

# 3. 初始化專案
firebase init hosting

# 4. 編譯並部署
flutter build web
firebase deploy
```

#### Netlify（最簡單）
1. 執行 `flutter build web`
2. 前往 https://app.netlify.com/drop
3. 將 `build/web` 資料夾拖曳上傳
4. 立即獲得網址！

#### GitHub Pages（免費）
```bash
# 1. 編譯
flutter build web --base-href "/your-repo-name/"

# 2. 部署到 gh-pages
# 需要先設定 GitHub Pages 在專案設定中
```

## ✅ 測試清單

在手機上測試這些功能：

- [ ] ✅ 行程管理 - 新增/查看行程
- [ ] ✅ 記帳功能 - 記錄支出
- [ ] ✅ 匯率轉換 - 轉換不同貨幣
- [ ] ✅ 翻譯功能 - 開啟 Google 翻譯
- [ ] ✅ 響應式介面 - 在不同手機尺寸正常顯示

## 🔧 常見問題

**Q: Flutter 未找到？**
A: 確保 Flutter SDK 已安裝並添加到 PATH

**Q: 無法在手機訪問？**
A: 
- 確認電腦和手機在同一網絡
- 確認防火牆允許 8080 端口
- 使用電腦的實際 IP，不是 localhost

**Q: 功能不正常？**
A: 
- 清除瀏覽器緩存
- 使用 Chrome DevTools 查看錯誤
- 確保使用 HTTPS（部署後）

## 🌐 瀏覽器支援

- ✅ iOS Safari 12+
- ✅ Android Chrome 80+
- ✅ 其他現代手機瀏覽器

## 📦 專案特點

- **響應式設計** - 自動適配手機螢幕
- **PWA 支援** - 可安裝到手機主畫面
- **離線功能** - 支援基本離線使用（需配置）
- **快速載入** - 優化的 Flutter Web 效能

## 🎯 下一步

1. 測試所有功能
2. 自訂 app 圖標（web/icons/）
3. 配置 PWA manifest
4. 部署到生產環境
5. 添加 Google Analytics（可選）

---

**提示**: 這是專為手機瀏覽器優化的網頁應用，不需要安裝到手機！直接用瀏覽器開啟即可。
