# My-Info-Card-SwiftUI

SwiftUI 名片式個人資訊卡。使用自訂字體與漸層背景，並提供電話與信箱連結。

![Preview](1.png)

## 功能
- 漸層/柔光背景搭配圓形頭像與卡片式聯絡資訊。
- 使用資料模型（Profile/Contact）集中管理文案與連結。
- 提供 `tel:`、`mailto:` 超連結，可直接撥號或開啟郵件。
- 自訂字體 Ranchers 已隨專案封裝，無需額外安裝。

## 環境需求
- Xcode 12 以上
- iOS 14 以上（SwiftUI 佈局）

## 快速開始
1. 開啟 `AppfromapeCard.xcodeproj`。
2. 選擇目標裝置或模擬器並執行。

### 自訂資訊
- 頭像：替換 `Assets.xcassets/appfromape` 圖片。
- 文字/聯絡方式：修改 `ContentView.swift` 內的 `Profile` 與 `contacts` 陣列。
- 字體：將其他字體檔放入 `fonts/`，並在 `Info.plist` 的 `UIAppFonts` 註冊。

## 隱私
本 App 僅顯示本機靜態資訊，不蒐集或傳輸任何使用者資料，也未整合分析或追蹤 SDK。聯絡按鈕僅在點擊時呼叫系統撥號/郵件功能。
