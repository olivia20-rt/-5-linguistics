<a id="top"></a>

<div align="center">

# 📚 Introduction to Linguistics — 語言學概論

**An interactive iOS SwiftUI companion app for exploring the structure, sounds, theories, and pioneers of human language.**  
**一款以 SwiftUI 打造的互動式 iOS 學習應用，帶你探索人類語言的結構、聲音、核心分支與重要學者。**

<br/>

[![Platform](https://img.shields.io/badge/Platform-iOS-8B5A2B?style=for-the-badge&logo=apple&logoColor=white)](#top)
[![Swift](https://img.shields.io/badge/Swift-5.0-F05138?style=for-the-badge&logo=swift&logoColor=white)](#top)
[![SwiftUI](https://img.shields.io/badge/Framework-SwiftUI-007AFF?style=for-the-badge&logo=swift&logoColor=white)](#top)
[![WebKit](https://img.shields.io/badge/Browser-WebKit_WebView-4A90E2?style=for-the-badge&logo=safari&logoColor=white)](#top)
[![Language](https://img.shields.io/badge/Docs-EN_%7C_繁體中文-6F4E37?style=for-the-badge)](#chinese)

<br/>

### 🌐 Language / 語言切換
[**🇺🇸 English Version**](#english) &nbsp;&nbsp;|&nbsp;&nbsp; [**🇹🇼 繁體中文版**](#chinese)

<br/>

### 🎬 Live App Demo / 操作展示

<img src="assets/demo.gif" alt="Introduction to Linguistics App Demo" width="280" />

</div>

---

<a id="english"></a>

## 🇺🇸 English Version

> 💡 **Quick Switch:** [Jump to 繁體中文版](#chinese) · [Back to Top](#top)

### ✨ Overview

**Introduction to Linguistics** is a bilingual (English / Traditional Chinese) educational iOS app built with **SwiftUI** and **WebKit**. Featuring a warm, editorial reading aesthetic, it guides learners from foundational questions (*"What is Linguistics?"*) through core linguistic subfields, key scholars, and curated external learning resources—all browsable directly inside the app.

---

### 📱 Screenshots

| 🌟 Welcome Splash | 📖 Intro Carousel | 🌿 Core Branches | 🔍 Branch Detail |
| :---: | :---: | :---: | :---: |
| <img src="assets/01_splash.png" width="190" alt="Splash Screen" /> | <img src="assets/02_intro.png" width="190" alt="Intro Carousel" /> | <img src="assets/03_branches.png" width="190" alt="Core Branches List" /> | <img src="assets/04_branch_detail.png" width="190" alt="Phonetics Detail" /> |

| 🔗 Learning Resources | 🧑‍🏫 Key Linguists | 📜 Linguist Profile |
| :---: | :---: | :---: |
| <img src="assets/05_resources.png" width="190" alt="Learning Resources" /> | <img src="assets/06_linguists.png" width="190" alt="Key Linguists List" /> | <img src="assets/07_linguist_detail.png" width="190" alt="Noam Chomsky Profile" /> |

---

### 🚀 Key Features

- 🎨 **Editorial Splash & Aesthetic Theme**
  - Custom warm paper backdrop (`AppBackgroundView`) with serif typography, subtle SF Symbol accents, and smooth animated entry into the main tab interface.
- 🗂️ **3-Card Interactive Intro Carousel (`IntroView`)**
  - Swipeable paged cards (*"What is Linguistics?"*, *"From Sound to Meaning"*, *"Linguistics & AI"*) with quick previous/next navigation buttons.
- 🌿 **Core Branches Explorer (`BranchesListView` & `BranchDetailView`)**
  - Deep dive into foundational subfields with bilingual titles, core definitions, and key concepts:
    | Branch | Chinese | Key Concepts Covered |
    | :--- | :--- | :--- |
    | 🔊 **Phonetics** | 語音學 | Articulatory Phonetics, IPA 國際音標, Consonants & Vowels |
    | 🧩 **Morphology** | 構詞學 | Morphemes (語素), Affixes (詞綴), Word Formation (構詞規則) |
    | 🌳 **Syntax** | 句法學 | Phrase Structure (詞組結構), Syntax Trees (句法樹狀圖), Recursion (遞歸性) |
- 🔗 **In-App Learning Resources (`BranchResourcesView`)**
  - Curated links (Interactive IPA Chart, CrashCourse Linguistics videos, Online Etymology Dictionary, Syntax Tree Generator, Wikipedia) opened seamlessly via SwiftUI's native `WebKit` `WebView`.
- 🧑‍🏫 **Key Linguists Profiles (`LinguistsView` & `LinguistDetailView`)**
  - Biographies, theoretical contributions, notable works, and one-tap Wikipedia access for four influential linguists:
    - **Noam Chomsky** — Generative Grammar & Cognitive Linguistics
    - **Ferdinand de Saussure** — Structuralism & Semiotics
    - **William Labov** — Sociolinguistics & Language Variation
    - **George Lakoff** — Cognitive Linguistics & Conceptual Metaphor Theory

---

### 🗂️ Project Structure

```text
#5-linguistics/
├── assets/                          # README screenshots & demo GIF
└── #5-linguistics/
    ├── MyApp.swift                  # App entry point (@main)
    ├── ContentView.swift            # Splash screen & root TabView (Intro, Branches, Linguists)
    ├── AppBackgroundView.swift      # Shared background image layer
    ├── IntroView.swift              # 3-page swipeable intro card carousel
    ├── BranchesListView.swift       # Core linguistic branches list
    ├── BranchDetailView.swift       # Branch summary, key concepts & resources button
    ├── BranchResourcesView.swift    # Curated external links rendered in WebView
    ├── LinguistsView.swift          # Key linguists directory
    ├── LinguistDetailView.swift     # Scholar bio, notable works & Wikipedia WebView
    ├── LinguisticsModels.swift      # Data models & static bilingual content
    └── Assets.xcassets/             # App icon, accent color & AppBg image
```

---

### 🛠️ Tech Stack & Requirements

| Item | Details |
| :--- | :--- |
| 🛠️ **Language** | Swift 5.0 |
| 🎨 **UI Framework** | SwiftUI (`NavigationStack`, `TabView`, `PageTabViewStyle`) |
| 🌐 **Web Integration** | `WebKit` (`WebView(url:)`) |
| 📱 **Platform** | iOS (iPhone & iPad) |
| 💻 **IDE** | Xcode |

### ▶️ Getting Started

1. Clone the repository:
   ```bash
   git clone https://github.com/olivia20-rt/-5-linguistics.git
   ```
2. Open `#5-linguistics.xcodeproj` in **Xcode**.
3. Select an iOS Simulator (or connected device) and press **`⌘R`** to build and run.

---

<div align="right">

[⬆️ Back to Top](#top) · [🇹🇼 切換至繁體中文版](#chinese)

</div>

---

<a id="chinese"></a>

## 🇹🇼 繁體中文版

> 💡 **快速切換：** [Switch to English Version](#english) · [回到頂部](#top)

### ✨ 專案簡介

**Introduction to Linguistics（語言學概論）** 是一款採用 **SwiftUI** 與 **WebKit** 開發的中英雙語教學 iOS App。整體採用溫暖典雅的紙張質感視覺設計，從「什麼是語言學？」出發，帶領使用者依序認識語言學的核心分支、代表性語言學者與精選延伸學習資源，並支援直接在 App 內透過 `WebView` 瀏覽線上教材與維基百科。

---

### 📱 畫面截圖

| 🌟 歡迎啟動頁 | 📖 互動介紹卡片 | 🌿 核心分支列表 | 🔍 分支詳細內容 |
| :---: | :---: | :---: | :---: |
| <img src="assets/01_splash.png" width="190" alt="歡迎啟動頁" /> | <img src="assets/02_intro.png" width="190" alt="互動介紹卡片" /> | <img src="assets/03_branches.png" width="190" alt="核心分支列表" /> | <img src="assets/04_branch_detail.png" width="190" alt="語音學詳細頁" /> |

| 🔗 精選學習資源 | 🧑‍🏫 重要學者列表 | 📜 學者個人簡介 |
| :---: | :---: | :---: |
| <img src="assets/05_resources.png" width="190" alt="精選學習資源" /> | <img src="assets/06_linguists.png" width="190" alt="重要學者列表" /> | <img src="assets/07_linguist_detail.png" width="190" alt="Noam Chomsky 簡介" /> |

---

### 🚀 核心功能亮點

- 🎨 **典雅歡迎頁與統一視覺風格**
  - 搭配襯線體標題、`AppBackgroundView` 暖色紙張背景與 SF Symbols 裝飾星芒，點擊 **Start Exploring** 即可流暢進入主分頁介面。
- 🗂️ **三頁式互動介紹卡片 (`IntroView`)**
  - 可左右滑動或點擊箭頭切換的三張主題卡（*語言的科學研究*、*從聲音到社會文化*、*語言學與現代科技*），快速建立語言學全景視野。
- 🌿 **語言學核心分支導覽 (`BranchesListView` & `BranchDetailView`)**
  - 提供雙語標題、核心定義與關鍵概念清單：
    | 分支名稱 | 英文 | 涵蓋關鍵概念 |
    | :--- | :--- | :--- |
    | 🔊 **語音學** | Phonetics | 發音語音學 (Articulatory Phonetics)、IPA 國際音標、子音與母音 |
    | 🧩 **構詞學** | Morphology | 語素 (Morphemes)、詞綴 (Affixes)、構詞規則 (Word Formation) |
    | 🌳 **句法學** | Syntax | 詞組結構 (Phrase Structure)、句法樹狀圖 (Syntax Trees)、遞歸性 (Recursion) |
- 🔗 **內建精選學習資源 (`BranchResourcesView`)**
  - 整合互動式 IPA 音標表、CrashCourse 教學影片、線上詞源辭典、句法樹生成器與維基百科，透過 `WebKit` 原生 `WebView` 直接在 App 內開啟閱讀。
- 🧑‍🏫 **重要語言學者專區 (`LinguistsView` & `LinguistDetailView`)**
  - 收錄四位近代關鍵語言學家的研究領域、學術貢獻、代表著作與一鍵開啟維基百科完整介紹：
    - **Noam Chomsky** — 生成文法與認知語言學 (Generative Grammar)
    - **Ferdinand de Saussure** — 結構主義與符號學 (Structuralism & Semiotics)
    - **William Labov** — 社會語言學與語言變異 (Sociolinguistics)
    - **George Lakoff** — 認知語言學與隱喻理論 (Cognitive Linguistics)

---

### 🗂️ 專案架構

```text
#5-linguistics/
├── assets/                          # README 截圖與操作示範 GIF
└── #5-linguistics/
    ├── MyApp.swift                  # App 進入點 (@main)
    ├── ContentView.swift            # 歡迎頁與主分頁導覽 (Intro / Branches / Linguists)
    ├── AppBackgroundView.swift      # 共用背景圖片視圖
    ├── IntroView.swift              # 可滑動的三頁式語言學介紹卡片
    ├── BranchesListView.swift       # 核心分支列表頁
    ├── BranchDetailView.swift       # 分支核心定義、關鍵概念與資源入口
    ├── BranchResourcesView.swift    # 外部學習資源列表與內嵌 WebView
    ├── LinguistsView.swift          # 重要學者列表頁
    ├── LinguistDetailView.swift     # 學者簡介、代表著作與維基百科 WebView
    ├── LinguisticsModels.swift      # 資料模型與靜態雙語內容
    └── Assets.xcassets/             # App 圖示、主題色與背景圖片資源
```

---

### 🛠️ 技術棧與環境需求

| 項目 | 說明 |
| :--- | :--- |
| 🛠️ **程式語言** | Swift 5.0 |
| 🎨 **介面框架** | SwiftUI (`NavigationStack`, `TabView`, `PageTabViewStyle`) |
| 🌐 **網頁整合** | `WebKit` (`WebView(url:)`) |
| 📱 **支援平台** | iOS（iPhone / iPad） |
| 💻 **開發工具** | Xcode |

### ▶️ 快速開始

1. 下載此專案：
   ```bash
   git clone https://github.com/olivia20-rt/-5-linguistics.git
   ```
2. 使用 **Xcode** 開啟 `#5-linguistics.xcodeproj`。
3. 選擇任一 iOS 模擬器或實機，按下 **`⌘R`** 即可編譯並執行。

---

<div align="center">

Made with ☕ & 📚 for Linguistics Lovers · [⬆️ Back to Top / 回到頂部](#top)

</div>
