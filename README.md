<div align="center">

<img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" />
<img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" />
<img src="https://img.shields.io/badge/API-NewsAPI-FF6B35?style=for-the-badge&logo=rss&logoColor=white" />

# 📰 News App

**A production-ready Flutter news application built with Clean Architecture, scalable state management, and real-world engineering practices.**

🚀 Designed to demonstrate **performance, architecture, and user experience excellence**

[Features](#-features) • [Architecture](#-architecture) • [Getting Started](#-getting-started) • [Tech Stack](#-tech-stack) • [Challenges](#-engineering-challenges--solutions) • [Roadmap](#-roadmap)

</div>

---

# ✨ Features

### 🌍 User Experience

* Multi-language support (**Arabic 🇪🇬 & English 🇺🇸**)
* Smooth and responsive UI across devices
* Elegant **Hero animations** for seamless navigation

### 📰 News Functionality

* Real-time **Top Headlines**
* Category-based browsing (Business, Technology, Sports…)
* Powerful **search with live results**

### ⚡ Performance & UX Enhancements

* Shimmer loading (Skeleton UI)
* Cached network images
* Pull-to-refresh support
* Smart error handling & retry

### 📡 Reliability

* Network connectivity detection
* Automatic retry on reconnect
* Graceful fallback for broken images

---

# 🏗️ Architecture

This project follows **Clean Architecture** principles to ensure scalability, maintainability, and testability.

```
Presentation Layer (UI)
        ↓
State Management (Cubit)
        ↓
Domain Logic (Repository)
        ↓
Data Layer (API / Services)
```

### 📁 Project Structure

```
lib/
│
├── core/
│   ├── networking/
│   ├── routing/
│   ├── utils/
│   └── widgets/
│
├── features/
│   ├── home/
│   └── search/
│
└── main.dart
```

### 🔄 State Flow

```
UI → Cubit → States → Repository → API → Response → UI
```

✔ Separation of concerns
✔ Scalable for large apps
✔ Easy to test & maintain

---

# 🚀 Getting Started

## 📌 Prerequisites

* Flutter SDK `>= 3.0.0`
* Dart SDK `>= 3.0.0`
* API Key from NewsAPI

---

## 1️⃣ Clone the Repository

```bash
git clone https://github.com/ahmedshawky7/news_app.git
cd news_app
```

---

## 2️⃣ Install Dependencies

```bash
flutter pub get
```

---

## 3️⃣ Configure API Key (Secure Way) 🔐

> ⚠️ **Important:** Never hardcode your API key in the source code.

Run the app using:

```bash
flutter run --dart-define=API_KEY=your_api_key_here
```

---

## 4️⃣ Access API Key in Code

```dart
class AppConstants {
  static const String appName = 'News App';
  static const String newsApiKey = String.fromEnvironment('API_KEY');
  static String language = 'ar';
}
```

---

## ⚠️ Alternative (Not Recommended)

```dart
static const String newsApiKey = 'your_api_key_here';
```

> ❌ This method is insecure and should only be used for quick testing.

---

# 🧰 Tech Stack

| Layer            | Technology           |
| ---------------- | -------------------- |
| UI               | Flutter              |
| State Management | flutter_bloc (Cubit) |
| Networking       | Dio                  |
| Navigation       | go_router            |
| Localization     | easy_localization    |
| Image Caching    | cached_network_image |
| Connectivity     | connectivity_plus    |

---

# 🧠 Engineering Challenges & Solutions

### 🔐 Secure API Handling

* Used `--dart-define` to inject API key at runtime
* Prevented exposing secrets in source control

---

### 🖼️ Broken Image URLs

* Implemented fallback system using `ImageHelper`
* Avoided UI crashes due to invalid URLs

---

### 🔁 Duplicate API Calls

* Controlled using internal flags (`_hasFetched`)
* Prevented unnecessary network usage

---

### 📡 Connectivity Edge Case

* App initializes with connectivity check
* Works correctly even if already connected

---

### 🌍 Dynamic Localization

* Language switch triggers fresh API request
* Ensures correct localized content

---

### 🎯 Hero Animation Conflict

* Unique Hero tags (`article_url`)
* Prevented animation crashes

---

# 📈 Roadmap

* 🌙 Dark Mode
* 📄 Pagination (Infinite Scroll)
* ⭐ Bookmark Articles
* 🔔 Push Notifications
* 🧪 Unit & Widget Testing
* 📦 Offline Mode (Local Cache)

---

# 🤝 Contributing

Contributions are welcome!

```bash
1. Fork the project
2. Create your branch (feature/new-feature)
3. Commit changes
4. Push to GitHub
5. Open Pull Request
```

---

# 📄 License

This project is licensed under the MIT License.

---

<div align="center">

## 👨‍💻 Ahmed Shawky

**Flutter Developer | AI Enthusiast**

💼 Open for Internships & Freelance
🚀 Passionate about building scalable mobile apps

[GitHub](https://github.com/ahmedshawky7)

---

⭐ If you like this project, give it a star!

</div>
