# 🚀 三種部署方式 - 選擇最適合你的

你的應用已經建置完成（在 `build/web` 資料夾），現在有三種方式可以部署：

---

## 方式 1: 安裝 Node.js 後使用 Firebase CLI（推薦）⭐

### 步驟 1: 安裝 Node.js

1. 下載 Node.js: https://nodejs.org/
2. 選擇 **LTS 版本**（推薦使用）
3. 執行安裝程式，使用預設設定
4. 安裝完成後，**重新開啟 PowerShell**

### 步驟 2: 驗證安裝

```powershell
node --version
npm --version
```

應該看到版本號碼（例如 v20.x.x 和 10.x.x）

### 步驟 3: 安裝 Firebase CLI

```powershell
npm install -g firebase-tools
```

### 步驟 4: 登入並部署

```powershell
# 登入 Firebase
firebase login

# 初始化（在專案資料夾執行）
cd c:\Users\eric1\Documents\Project
firebase init hosting

# 部署
firebase deploy --only hosting
```

**設定選項**：
- 專案: 選擇 `tripgo-3a645`
- 公開目錄: 輸入 `build/web`
- 單頁應用: 輸入 `y`
- 覆寫 index.html: 輸入 `N`

---

## 方式 2: 使用 Firebase Console 直接上傳（最簡單）✨

不需要安裝任何工具！

### 步驟：

1. **開啟 Firebase Console Hosting 頁面**  
   https://console.firebase.google.com/project/tripgo-3a645/hosting

2. **點擊「開始使用」**（如果是第一次使用）

3. **選擇上傳方式**
   - 如果看到「拖放檔案」或「上傳」選項，使用它
   - 將整個 `c:\Users\eric1\Documents\Project\build\web` 資料夾內的**所有檔案**拖放上傳

4. **完成！**  
   上傳完成後會得到網址：https://tripgo-3a645.web.app

> ⚠️ 注意：Console 直接上傳可能在某些 Firebase 專案設定中不可用，如果看不到此選項，請使用方式 1 或方式 3。

---

## 方式 3: 使用網頁版靜態網站託管服務

如果 Firebase 不方便，可以使用其他服務：

### Netlify（推薦）

1. 前往 https://www.netlify.com/
2. 註冊/登入（可使用 GitHub 或 Google 帳號）
3. 點擊 **「Add new site」** → **「Deploy manually」**
4. 拖放整個 `build/web` 資料夾
5. 完成！會得到一個 `.netlify.app` 的網址

**優點**：
- 不需要安裝任何工具
- 免費方案很慷慨
- 自動 HTTPS
- 每次上傳會保留歷史版本

### Vercel

1. 前往 https://vercel.com/
2. 註冊/登入
3. **「Add New」** → **「Project」**
4. 拖放 `build/web` 資料夾
5. 完成！

---

## 🎯 我的建議

### 如果你想要：
- **長期使用、完整功能** → 選擇 **方式 1**（安裝 Node.js 和 Firebase CLI）
- **最快速、最簡單** → 選擇 **方式 3**（Netlify 拖放上傳）
- **使用 Firebase 但不想安裝** → 選擇 **方式 2**（Firebase Console 上傳）

---

## 📝 完成 Firestore 設定（重要！）

無論選擇哪種部署方式，都必須先啟用 Firestore：

1. 前往: https://console.firebase.google.com/project/tripgo-3a645/firestore
2. 點擊「建立資料庫」
3. 選擇「測試模式」
4. 地區選「asia-east1」
5. 點擊「啟用」

**不啟用 Firestore，應用無法儲存資料！**

---

## 🌐 取得分享網址

部署完成後：

- **Firebase**: https://tripgo-3a645.web.app
- **Netlify**: https://[你的專案名稱].netlify.app
- **Vercel**: https://[你的專案名稱].vercel.app

直接把網址傳給朋友就可以一起使用了！

---

## 💡 更新應用

每次修改程式碼後：

```powershell
# 1. 重新建置
flutter build web --release

# 2. 重新部署
# Firebase:
firebase deploy --only hosting

# Netlify/Vercel:
# 直接拖放新的 build/web 資料夾覆蓋
```

---

## ❓ 需要協助？

選擇好部署方式後告訴我，我可以提供更詳細的步驟！
