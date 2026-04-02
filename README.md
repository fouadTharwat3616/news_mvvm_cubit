# 📰 NewsCloud - Professional Flutter News App

A robust, high-performance news application built with **Flutter**, following the **MVVM** (Model-View-ViewModel) architecture and managed by **Cubit**. The app provides a seamless multi-language experience with real-time news updates and advanced search capabilities.

---

## 🚀 Key Features

*   🌍 **Full Localization (i18n)**: Seamlessly switch between **English** and **Arabic** with complete **RTL/LTR** layout support.
*   🔍 **Smart Search**: Dedicated search functionality to find specific news articles instantly using real-time API queries.
*   🗂️ **Dynamic Categories**: Browse news across multiple categories like **Sports, Health, Science, Business, and Technology**.
*   🌐 **Source-Based Filtering**: Integrated filtering to view news from world-leading providers (BBC, ESPN, etc.).
*   📄 **Rich Article Details**: A clean, typography-focused view for reading news summaries comfortably.
*   🔗 **In-App Web Navigation**: Open full source articles directly within the app using `url_launcher`.
*   🎨 **Premium UI/UX**: Professional design featuring custom background patterns and consistent branding.

---

## 📸 App Showcase

### 🌍 Multi-Language & RTL Support


| English Version (LTR) | Arabic Version (RTL) |
| :---: | :---: |
| <img src="screenshots/Home_Screen.png" width="280"> | <img src="screenshots/Home_screen_Arabic.png" width="280"> |

### 📰 Core Functionality


| Splash Screen | Search Screen | News Feed | Article Details | Settings |
| :---: | :---: | :---: | :---: | :---: |
| <img src="screenshots/splash.png" width="150"> | <img src="screenshots/Search_Screen.png" width="150"> | <img src="screenshots/News_Screen.png" width="150"> | <img src="screenshots/News_Details_Screen.png" width="150"> | <img src="screenshots/Settings_screen.png" width="150"> |

---

## 🏗️ Architecture & Logic

The project is built on **Clean Architecture** principles to ensure the code is testable and maintainable:

*   **View**: Pure Flutter widgets that reflect the current state.
*   **ViewModel (Cubit)**: Handles business logic, API calls, and state transitions (Loading, Success, Error).
*   **Model**: Defines the data structure and handles JSON serialization/deserialization.

---

## 🛠️ Tech Stack

* **Framework**: Flutter - UI Toolkit.
* **State Management**: Cubit (Flutter Bloc) - Logic & State.
* **Networking**:Powerful HTTP client.
* **Navigation**: URL Launcher - External link handling.
* **Localization**: Built-in Flutter Localization for English & Arabic support.

---

## ⚙️ Installation & Setup
1. **Clone the repository:**
   ```bash
   git clone https://github.com/fouadTharwat3616/news_mvvm_cubit

2. **Install dependencies:**
   ```bash
   flutter pub get
3. **Run the app:**
   ```bash
   flutter run

---

## 👨‍💻 Author
* Fouad Tharwat
* https://github.com/fouadTharwat3616/news_mvvm_cubit
