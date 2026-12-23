# ChefSync 🍳📱

A SwiftUI iOS app for browsing recipes, saving favorites and reading them offline. Recipes are fetched from [TheMealDB](https://www.themealdb.com/) and cached on device.

Built using **Swift**, **SwiftUI**, **SwiftData** and the **Observation** framework.

---

## 📸 Screenshots

| Recipe List | Search | Recipe Detail | Favorites |
|:---:|:---:|:---:|:---:|
| <img src="Screenshots/list.png" width="200"> | <img src="Screenshots/search.png" width="200"> | <img src="Screenshots/detail.png" width="200"> | <img src="Screenshots/favorites.png" width="200"> |

---

## 🌟 Features

- **Recipe Browsing**: View recipes with thumbnail, category and cuisine, with full instructions on a detail screen.
- **Instant Search**: Search saved recipes by title or category without a network call for each keystroke.
- **Category Filtering**: Filter with pills generated from the categories of the saved recipes.
- **Favorites**: Bookmark recipes, and keep them marked even after data is refreshed.
- **Offline Support**: Previously fetched recipes stay available through SwiftData. Images need a connection unless already cached by the system.
- **Pull to Refresh**: Sync the latest results from the API.
- **State Handling**: Loading, error and empty states for a clear user experience.

---

## 🛠️ Tech Stack & Architecture

- **Language**: Swift
- **UI Framework**: SwiftUI
- **Architecture**: MVVM (Model-View-ViewModel)
- **State Management**: `@Observable` macro
- **Persistence**: SwiftData
- **Networking**: `URLSession` with async/await and `Codable`
- **Dependencies**: None

---

## 📂 Project Structure

```
ChefSync/
├── App/          # App entry point and assets
├── Model/        # SwiftData model and API response types
├── View/         # Recipe list and detail screens
├── ViewModel/    # Loading, filtering and refresh logic
└── Managers/     # Networking and persistence services
```

---

## 🚀 Getting Started

**Requirements:** Xcode 27 and iOS 17.6 or later.

1. Clone this repository.
2. Open `ChefSync.xcodeproj` in Xcode.
3. Choose a simulator and press `Cmd + R`.

No API key setup is needed.
