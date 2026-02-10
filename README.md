# VoyageFlow - 旅遊管理網頁應用程式

一個可在手機瀏覽器上運行的旅遊管理網頁應用，使用 Flutter Web 開發，遵循 Clean Architecture 設計原則。

## 🌟 專案簡介

VoyageFlow 是一個響應式網頁應用，可在 iOS 和 Android 手機瀏覽器上完美運行，整合了行程規劃、記帳、匯率轉換、地圖導航和翻譯功能，是您旅行的最佳夥伴。

## 📱 核心功能

1. **行程管理 (Itinerary Management)** - 創建、編輯和組織您的旅行計劃
2. **Google Maps 導航** - 整合地圖導航功能
3. **Google Translate 快速翻譯** - 一鍵開啟翻譯服務
4. **多幣別記帳 (Expense Tracker)** - 支援多種貨幣的支出追蹤
5. **實時匯率轉換 (Live Exchange Rate)** - 即時匯率查詢與轉換

## 🏗️ 專案架構

本專案採用 **Clean Architecture**，分為三層：

```
lib/
├── core/                  # 核心功能層
│   ├── constants/        # 常量定義
│   ├── errors/           # 錯誤處理
│   ├── utils/            # 工具函數
│   └── usecases/         # 用例基礎類別
├── features/              # 功能模組
│   ├── itinerary/        # 行程管理
│   ├── expenses/         # 支出記帳
│   ├── exchange_rate/    # 匯率轉換
│   ├── maps/             # 地圖服務
│   └── translator/       # 翻譯服務
│       ├── data/          # 資料層
│       ├── domain/        # 領域層
│       └── presentation/  # 呈現層
└── injection_container.dart  # 依賴注入容器
```

### 架構層級說明

每個功能模組包含：
- **Domain** - 實體(Entities)、倉儲介面(Repositories)、用例(Use Cases)
- **Data** - 數據源(Data Sources)、模型(Models)、倉儲實作(Repository Implementations)  
- **Presentation** - UI 頁面(Pages)、組件(Widgets)、狀態管理(BLoC)

## 🚀 開始使用

### 前置需求

- Flutter SDK (>=3.0.0)
- Dart SDK
- Chrome 瀏覽器（開發測試用）
- VS Code 或任何文字編輯器
- Exchange Rate API Key（匯率功能，可選）
- 支援的手機瀏覽器：iOS Safari、Android Chrome

### 安裝步驟

1. **克隆專案**
   ```bash
   git clone <repository-url>
   cd Project
   ```

2. **安裝依賴**
   ```bash
   flutter pub get
   ```

3. **配置 API Keys**（可選）
   
   如需使用匯率轉換功能，編輯 [lib/core/constants/api_constants.dart](lib/core/constants/api_constants.dart)

4. **運行 Web 應用**
   ```bash
   # 在開發模式下運行（自動開啟 Chrome）
   flutter run -d chrome
   
   # 或在 Web 服務器上運行
   flutter run -d web-server --web-port=8080
   ```

5. **編譯為生產版本**
   ```bash
   flutter build web
   ```
   
   編譯後的文件會在 `build/web/` 資料夾中

6. **在手機上測試**
   - 運行 `flutter run -d web-server --web-port=8080 --web-hostname=0.0.0.0`
   - 在手機瀏覽器輸入：`http://你的電腦IP:8080`
   - 或部署到任何網頁伺服器（如 Firebase Hosting、Netlify）

## 📦 技術棧

### 核心框架
- **Flutter** - UI 框架
- **Dart** - 程式語言
- **Material 3** - UI 設計系統

### 主要依賴

#### 狀態管理與架構
- **flutter_bloc** (^8.1.3) - BLoC 狀態管理
- **get_it** (^7.6.4) - 依賴注入容器
- **equatable** (^2.0.5) - 值對象比較

#### 網絡與 API
- **dio** (^5.4.0) - HTTP 客戶端
- **http** (^1.1.2) - HTTP 請求庫

#### Google 服務整合
- **google_maps_flutter** (^2.5.3) - Google Maps
- **url_launcher** (^6.2.2) - 開啟外部 URL/App

#### 本地存儲
- **shared_preferences** (^2.2.2) - 鍵值對存儲
- **sqflite** (^2.3.0) - SQLite 數據庫

#### 國際化與格式化
- **intl** (^0.18.1) - 日期、貨幣格式化

## 🧪 測試

運行測試：
```bash
flutter test
```

運行測試覆蓋率：
```bash
flutter test --coverage
```

## 📱 支援平台

- ✅ **Web（手機瀏覽器）** - 主要平台
  - iOS Safari (iOS 12+)
  - Android Chrome (Android 8+)
  - 其他現代手機瀏覽器
- ✅ **桌面瀏覽器** - 完整支援（開發測試用）
- 📱 **響應式設計** - 自動適配手機螢幕

## 🔧 開發指南

### 新增功能模組

1. 在 `lib/features/` 下創建新資料夾
2. 按照 Clean Architecture 結構創建三層：
   ```
   new_feature/
   ├── data/
   │   ├── datasources/
   │   ├── models/
   │   └── repositories/
   ├── domain/
   │   ├── entities/
   │   ├── repositories/
   │   └── usecases/
   └── presentation/
       ├── bloc/
       ├── pages/
       └── widgets/
   ```

3. 在 [lib/injection_container.dart](lib/injection_container.dart) 註冊依賴

### 依賴注入使用

```dart
// 取得依賴
final repository = sl<ItineraryRepository>();

// 註冊依賴
sl.registerLazySingleton<Repository>(() => RepositoryImpl(sl()));
```

### 狀態管理（BLoC）

```dart
// Event
class LoadData extends MyEvent {}

// State
class DataLoaded extends MyState {
  final List<Item> items;
  DataLoaded(this.items);
}

// Bloc
class MyBloc extends Bloc<MyEvent, MyState> {
  @override
  Stream<MyState> mapEventToState(MyEvent event) async* {
    if (event is LoadData) {
      yield DataLoaded(await repository.getData());
    }
  }
}
```

## 📝 注意事項

### 重要提醒

1. **瀏覽器相容性**: 建議使用最新版本的 Chrome、Safari、Firefox
2. **網頁存儲**: 使用瀏覽器的 localStorage（無需額外設定）
3. **匯率 API**: 使用免費的 exchangerate-api.com，每月有請求次數限制
4. **HTTPS**: 部署到生產環境時建議使用 HTTPS
5. **PWA**: 可配置為漸進式網頁應用（PWA），支援離線使用和安裝到手機主畫面

### 部署到網頁伺服器

**選項 1: Firebase Hosting（推薦）**
```bash
flutter build web
firebase init hosting
firebase deploy
```

**選項 2: Netlify**
1. 執行 `flutter build web`
2. 將 `build/web` 資料夾拖曳到 Netlify

**選項 3: GitHub Pages**
1. 執行 `flutter build web --base-href /repository-name/`
2. 將 `build/web` 內容推送到 gh-pages 分支

**選項 4: 自己的伺服器**
- 將 `build/web` 資料夾部署到任何支援靜態網頁的伺服器
- 確保設定正確的 MIME types

## 🎨 UI/UX 設計

- 採用 **Material Design 3** 設計語言
- 支援亮色/暗色主題
- 響應式設計，適配不同螢幕尺寸
- 直覺的底部導航欄

## 🚀 功能展示

### 行程管理
- ✅ 新增/編輯/刪除行程
- ✅ 設定起始與結束日期
- ✅ 添加地點與座標
- ✅ 直接導航到目的地

### 記帳功能
- ✅ 多幣別支出記錄
- ✅ 分類管理
- ✅ 支出統計

### 匯率轉換
- ✅ 即時匯率查詢
- ✅ 多幣別轉換
- ✅ 支援常用貨幣（USD, EUR, JPY, TWD 等）

### 翻譯功能
- ✅ 快速開啟 Google Translate
- ✅ 預設目標語言
- ✅ 文字輸入翻譯

## 🤝 貢獻指南

歡迎貢獻！請遵循以下步驟：

1. Fork 專案
2. 創建功能分支 (`git checkout -b feature/AmazingFeature`)
3. 提交變更 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 開啟 Pull Request

## 📄 授權

本專案採用 MIT License - 詳見 LICENSE 文件

## 👨‍💻 作者

VoyageFlow Team

## 🙏 致謝

感謝所有開源套件的貢獻者！

---

**開發提示**: 這是一個完整的起始專案框架，您可以根據實際需求進行擴展和客製化。建議先實作本地數據庫存儲，然後逐步添加雲端同步功能。
