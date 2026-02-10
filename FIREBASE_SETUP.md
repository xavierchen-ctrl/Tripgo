# Firebase 後端設置指南

## 完成設置步驟

### 1. 安裝依賴
```bash
flutter pub get
```

### 2. 設置 Firebase 專案

1. **前往 Firebase Console**
   - https://console.firebase.google.com/
   - 點擊「新增專案」，輸入專案名稱：VoyageFlow

2. **啟用 Firestore Database**
   - 點擊左側選單「Firestore Database」
   - 點擊「建立資料庫」
   - 選擇「測試模式」（開發用）
   - 選擇地區：asia-east1 (台灣)

3. **新增 Web 應用程式**
   - 點擊專案設定 ⚙️
   - 在「您的應用程式」下點擊 Web 圖示 `</>`
   - 輸入應用程式暱稱：VoyageFlow Web
   - 複製 Firebase SDK 配置資訊

4. **更新 Firebase 配置**
   - 打開 `lib/core/config/firebase_config.dart`
   - 將複製的配置資訊貼上，替換 `YOUR_*` 的值

### 3. 設定 Firestore 安全規則（重要！）

在 Firebase Console → Firestore Database → 規則，貼上以下規則：

**開發環境（允許所有讀寫）**：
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

**生產環境（建議加上驗證）**：
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /itinerary_items/{itemId} {
      allow read: if true;
      allow write: if true;  // 之後可改為需要驗證
    }
    match /expenses/{expenseId} {
      allow read: if true;
      allow write: if true;  // 之後可改為需要驗證
    }
  }
}
```

### 4. 修改程式碼使用 Firebase

**選項 A：使用 Firebase（多人共用）**
- 在 `injection_container.dart` 中註冊 Firebase Data Sources
- 資料會自動同步到所有裝置

**選項 B：使用 Local Storage（單機使用）**
- 保持目前的 Local Data Sources
- 資料只存在本地瀏覽器

### 5. 執行應用程式

```bash
flutter run -d chrome
```

## 資料結構

### Itinerary Items (行程)
```json
{
  "id": "string",
  "title": "string",
  "description": "string",
  "startDate": "ISO8601 string",
  "endDate": "ISO8601 string",
  "startTime": {"hour": number, "minute": number},
  "endTime": {"hour": number, "minute": number},
  "location": "string",
  "latitude": number,
  "longitude": number
}
```

### Expenses (記帳)
```json
{
  "id": "string",
  "name": "string",
  "amount": number,
  "payer": "string",
  "date": "ISO8601 string",
  "note": "string"
}
```

## 功能特色

✅ **即時同步** - 所有裝置自動更新
✅ **多人協作** - 團隊成員同時編輯
✅ **離線支援** - Firestore 自動快取資料
✅ **免費額度** - 每日 50,000 次讀取、20,000 次寫入

## 疑難排解

### 錯誤：Firebase not initialized
- 確認已完成步驟 2-4
- 檢查 `firebase_config.dart` 中的值是否正確

### 資料無法寫入
- 檢查 Firestore 安全規則
- 確認網路連線正常

### CORS 錯誤
- 在 Firebase Console 中確認已新增 Web 應用程式
- 檢查網域是否在允許清單中

## 下一步

- [ ] 實作使用者驗證（Firebase Auth）
- [ ] 設定生產環境安全規則
- [ ] 部署到 Firebase Hosting
- [ ] 加入圖片上傳功能（Firebase Storage）
