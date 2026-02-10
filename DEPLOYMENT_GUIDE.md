# VoyageFlow 多人共編部署指南

## 🎯 目標
讓朋友可以通過網址訪問你的旅遊 App，並即時共同編輯行程和記帳資料。

## 📋 完整步驟

### 步驟 1: 啟用 Firebase Firestore（必須）

1. **開啟 Firebase Console**
   - 前往: https://console.firebase.google.com/
   - 選擇專案: **Tripgo** (tripgo-3a645)

2. **建立 Firestore Database**
   ```
   左側選單 → Firestore Database → 建立資料庫
   ```

3. **選擇模式**
   - 選擇：**以測試模式啟動**（開發階段使用）
   - 點擊「下一步」

4. **選擇地區**
   - 建議選擇：**asia-east1 (台灣)**
   - 點擊「啟用」
   - 等待約 1-2 分鐘建立完成

5. **設定安全規則**（測試階段）
   ```
   Firestore Database → 規則標籤
   ```
   
   複製以下規則（允許所有讀寫，僅供測試）：
   ```
   rules_version = '2';
   service cloud.firestore {
     match /databases/{database}/documents {
       match /{document=**} {
         allow read, write: if true;
       }
     }
   }
   ```
   
   點擊「發布」

### 步驟 2: 安裝 Firebase CLI

在 PowerShell 執行：
```powershell
npm install -g firebase-tools
```

驗證安裝：
```powershell
firebase --version
```

### 步驟 3: 登入 Firebase

```powershell
firebase login
```

這會開啟瀏覽器，使用你的 Google 帳號登入。

### 步驟 4: 初始化 Firebase Hosting

在專案資料夾執行：
```powershell
cd c:\Users\eric1\Documents\Project
firebase init hosting
```

選項設定：
- **Use an existing project**: 選擇 **tripgo-3a645**
- **What do you want to use as your public directory?**: 輸入 `build/web`
- **Configure as a single-page app?**: 輸入 `y` (Yes)
- **Set up automatic builds and deploys with GitHub?**: 輸入 `n` (No)
- **File build/web/index.html already exists. Overwrite?**: 輸入 `n` (No)

### 步驟 5: 建置應用

```powershell
flutter build web --release
```

這會在 `build/web` 資料夾產生可部署的檔案。

### 步驟 6: 部署到 Firebase Hosting

```powershell
firebase deploy --only hosting
```

完成後會顯示類似：
```
✔  Deploy complete!

Hosting URL: https://tripgo-3a645.web.app
```

### 步驟 7: 分享給朋友

**你的應用網址會是：**
```
https://tripgo-3a645.web.app
```

或

```
https://tripgo-3a645.firebaseapp.com
```

🎉 **直接把這個網址分享給朋友，他們就能一起編輯了！**

## 🔄 後續更新流程

每次修改程式碼後，重新部署：

```powershell
# 1. 重新建置
flutter build web --release

# 2. 部署
firebase deploy --only hosting
```

## 📱 測試多人共編

1. 在自己的瀏覽器開啟應用
2. 新增一個行程或記帳項目
3. 用手機或另一個瀏覽器開啟同樣的網址
4. 重新整理頁面，應該能看到剛才新增的資料
5. 在不同裝置新增/編輯資料，都會同步到 Firestore

## ⚠️ 注意事項

### 測試模式的安全規則
目前設定允許任何人讀寫資料。正式上線前應該改為：

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // 只允許已認證的使用者
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

### 建議後續改進
1. **加入使用者認證**：Firebase Authentication (Google 登入、Email 登入等)
2. **資料存取權限**：只能編輯自己建立的項目
3. **多旅程支援**：每個使用者可建立多個旅程
4. **邀請系統**：透過邀請連結加入特定旅程

## 🆘 常見問題

**Q: 朋友看不到我新增的資料？**
A: 確認已完成步驟 1（啟用 Firestore），並且步驟 2 已更新程式碼使用 Firebase。

**Q: 部署後更新沒有生效？**
A: 清除瀏覽器快取或使用無痕模式測試。

**Q: Firebase Hosting 費用？**
A: Spark 免費方案每月有 10GB 儲存空間和 360MB/天傳輸量，足夠個人和小團隊使用。

**Q: 如何刪除已部署的應用？**
A: 在 Firebase Console → Hosting 頁面可以刪除部署。

## 📞 支援

如遇問題，請查看：
- Firebase 文件: https://firebase.google.com/docs
- Flutter Web 部署: https://docs.flutter.dev/deployment/web
