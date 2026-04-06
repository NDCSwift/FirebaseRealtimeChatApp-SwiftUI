# 💬 Firebase Realtime Chat App — SwiftUI

A SwiftUI chat app powered by Firebase Realtime Database and Firebase Auth — demonstrating real-time message syncing, user authentication, and a clean bubble-style chat UI.

---

## 🤔 What this is

This project shows how to build a live multi-user chat app in SwiftUI using Firebase Realtime Database for instant message delivery and Firebase Authentication for user identity. Messages appear across all connected devices in real time without polling — making it a solid foundation for any chat or collaborative feature.

## ✅ Why you'd use it

- **Firebase Realtime Database** — messages sync instantly to all connected clients
- **`AuthViewModel`** — manages Firebase Auth sign-in/sign-out state
- **`ChatViewModel`** — observes the database and publishes new messages reactively
- **`MessageBubble` component** — styled outgoing/incoming bubble UI
- **MVVM pattern** — clean separation of auth, data, and view layers

## 📺 Watch on YouTube

[![Watch on YouTube](https://img.shields.io/badge/YouTube-Watch%20the%20Tutorial-red?style=for-the-badge&logo=youtube)](https://youtu.be/p2b3hlDC8Mk)

> This project was built for the [NoahDoesCoding YouTube channel](https://www.youtube.com/@NoahDoesCoding97).

---

## 🚀 Getting Started

### 1. Clone the Repo
```bash
git clone https://github.com/NDCSwift/FirebaseRealtimeChatApp-SwiftUI.git
cd FirebaseRealtimeChatApp-SwiftUI
```

### 2. Add Your Firebase Config

> ⚠️ **REQUIRED:** Add your `GoogleService-Info.plist` before building.
> 1. Go to [firebase.google.com](https://firebase.google.com) and create a project.
> 2. Add an iOS app and download the `GoogleService-Info.plist`.
> 3. Drag it into the Xcode project root.

### 3. Open in Xcode
Double-click `RealtimeChatApp.xcodeproj`.

### 4. Set Your Development Team
TARGET → Signing & Capabilities → Team

### 5. Update the Bundle Identifier
Change `com.example.MyApp` to match your Firebase project bundle ID.

---

## 🛠️ Notes
- Enable **Email/Password** auth in Firebase Console → Authentication.
- Enable **Realtime Database** and set appropriate rules.
- The `GoogleService-Info.plist` is NOT included — you must provide your own.

## 📦 Requirements
- Xcode 16+
- iOS 17+
- Firebase project with Realtime Database and Auth enabled

📺 [Watch the guide on YouTube](https://youtu.be/p2b3hlDC8Mk)
