# 🚀 VoyageFlow 分享給朋友 - 快速開始

## ✅ 你已經完成的步驟

1. ✅ Firebase 專案已建立 (Tripgo - tripgo-3a645)
2. ✅ API Key 已配置
3. ✅ 程式碼已更新為使用 Firebase Firestore
4. ✅ Flutter build 正在進行中...

## 📝 接下來需要做的 3 個步驟

### 步驟 1: 啟用 Firestore Database（重要！）

這一步非常重要，否則朋友無法看到彼此的資料。

1. 打開 Firebase Console: https://console.firebase.google.com/project/tripgo-3a645/firestore

2. 點擊「建立資料庫」

3. 選擇「以測試模式啟動」
   - 這會允許所有人讀寫資料（適合開發測試）

4. 選擇地區：**asia-east1 (台灣)**

5. 點擊「啟用」，等待 1-2 分鐘

6. 啟用後，點擊「規則」標籤，確認規則如下：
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

### 步驟 2: 安裝 Firebase CLI 並登入

在 PowerShell 執行：

```powershell
# 安裝 Firebase CLI
npm install -g firebase-tools

# 登入（會開啟瀏覽器）
firebase login
```

### 步驟 3: 初始化並部署

```powershell
# 確保在專案資料夾
cd c:\Users\eric1\Documents\Project

# 初始化 Firebase Hosting
firebase init hosting
```

**重要設定選項**：
- **Use an existing project**: 選擇 `tripgo-3a645`
- **What do you want to use as your public directory?**: 輸入 `build/web`
- **Configure as a single-page app?**: 輸入 `y`
- **Set up automatic builds with GitHub?**: 輸入 `n`
- **Overwrite build/web/index.html?**: 輸入 `N` (重要！)

然後部署：

```powershell
firebase deploy --only hosting
```

## 🎉 完成！取得分享連結

部署完成後，你會看到類似這樣的訊息：

```
✔  Deploy complete!

Hosting URL: https://tripgo-3a645.web.app
```

**把這個網址分享給朋友就可以了！**

替代網址也可以用：
- https://tripgo-3a645.firebaseapp.com

## 📱 測試多人共編

1. 在電腦開啟 https://tripgo-3a645.web.app
2. 新增一個行程或記帳項目
3. 用手機或另一個瀏覽器開啟同樣的網址
4. 重新整理頁面
5. ✅ 應該能看到剛才新增的資料！

## 🔄 後續更新

每次修改程式碼後：

```powershell
# 重新建置
flutter build web --release

# 重新部署
firebase deploy --only hosting
```

大約 1-2 分鐘就能更新完成！

## ⚠️ 注意事項

1. **測試模式的安全性**：目前設定允許任何人讀寫，適合測試使用
2. **資料同步**：可能需要重新整理頁面才能看到其他人的更新
3. **網路連線**：需要網路連線才能同步資料到 Firebase

## 💡 建議

- 在群組裡分享網址給想一起編輯的朋友
- 建議大家加入書籤，方便隨時開啟
- 手機上可以「加入主畫面」，像 App 一樣使用

## 🆘 遇到問題？

**問：朋友看不到我新增的資料？**
答：
1. 確認已完成步驟 1（啟用 Firestore）
2. 請朋友重新整理頁面
3. 檢查網路連線

**問：顯示錯誤訊息？**
答：檢查 Firebase Console 的 Firestore 是否已啟用

**問：如何更新網站？**
答：執行 `flutter build web --release` 和 `firebase deploy --only hosting`
