# Firebase CLI 快速指令參考

## 安裝與登入

```powershell
# 安裝 Firebase CLI
npm install -g firebase-tools

# 登入 Firebase
firebase login

# 查看目前登入的帳號
firebase login:list

# 登出
firebase logout
```

## 初始化專案

```powershell
# 初始化 Hosting（選擇此項來部署網站）
firebase init hosting

# 完整初始化（會詢問要啟用哪些功能）
firebase init
```

初始化設定：
- **專案**: 選擇 tripgo-3a645
- **公開目錄**: `build/web`
- **單頁應用**: Yes
- **自動建置**: No
- **覆寫 index.html**: No

## 建置與部署

```powershell
# 1. 建置 Flutter Web 應用
flutter build web --release

# 2. 部署到 Firebase Hosting
firebase deploy --only hosting

# 部署特定網站（如果有多個）
firebase deploy --only hosting:tripgo-3a645
```

## 檢視與管理

```powershell
# 在本地預覽部署前的結果
firebase serve

# 檢視部署歷史
firebase hosting:channel:list

# 檢視目前專案資訊
firebase projects:list

# 切換專案
firebase use tripgo-3a645
```

## 故障排除

```powershell
# 清除建置快取
flutter clean
flutter pub get
flutter build web --release

# 檢查 Firebase CLI 版本
firebase --version

# 重新部署（強制）
firebase deploy --only hosting --force
```

## 部署後的網址

主要網址：
- https://tripgo-3a645.web.app
- https://tripgo-3a645.firebaseapp.com

## Firebase Console 快捷連結

- 專案總覽: https://console.firebase.google.com/project/tripgo-3a645
- Hosting 設定: https://console.firebase.google.com/project/tripgo-3a645/hosting
- Firestore 資料庫: https://console.firebase.google.com/project/tripgo-3a645/firestore
- 專案設定: https://console.firebase.google.com/project/tripgo-3a645/settings/general
