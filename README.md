# 💬 Chat App With Firebase

A modern, scalable, and production-ready real-time chat application built with **Flutter** and **Firebase**, following **Clean Architecture** principles and industry best practices.

Designed to demonstrate how to build maintainable Flutter applications with real-time communication, authentication, state management, and a clean code structure suitable for large-scale projects.

---

## 📸 Preview
<img width="230" height="496" alt="16" src="https://github.com/user-attachments/assets/4d4e9258-acd9-4ce8-b935-cba499ce9e7c" />
<img width="276" height="582" alt="15" src="https://github.com/user-attachments/assets/618ceae3-15d1-4dba-b8c3-b0693babfcef" />
<img width="555" height="604" alt="14" src="https://github.com/user-attachments/assets/24906b48-994b-4e04-86ea-512d2cb66cbd" />
<img width="276" height="579" alt="13" src="https://github.com/user-attachments/assets/e76997c8-153b-4181-bdc7-b7825cf05636" />
<img width="267" height="595" alt="12" src="https://github.com/user-attachments/assets/aebdb9c0-d66a-4eb7-a9c1-6cbc17447783" />
<img width="270" height="592" alt="11" src="https://github.com/user-attachments/assets/ed9d3646-5867-4fd4-8dfe-e4910bf6af95" />
<img width="277" height="584" alt="10" src="https://github.com/user-attachments/assets/988499a0-523d-4ad8-a2d0-e3a6f80a3097" />
<img width="276" height="588" alt="9" src="https://github.com/user-attachments/assets/ac05acf4-7cad-4758-b276-a37471a6343b" />
<img width="278" height="572" alt="8" src="https://github.com/user-attachments/assets/c0754001-d058-4ae4-807d-5be6b80c4d11" />
<img width="278" height="599" alt="7" src="https://github.com/user-attachments/assets/2c95b56b-e33d-492a-b0bf-7b8f77c932e5" />
<img width="267" height="593" alt="6" src="https://github.com/user-attachments/assets/7face43a-c6f7-421b-9bfb-269a2ee3ddeb" />
<img width="290" height="587" alt="5" src="https://github.com/user-attachments/assets/c7b46b37-0e10-46b3-8bf5-596a0f521fed" />
<img width="271" height="592" alt="4" src="https://github.com/user-attachments/assets/ed943f88-96f0-427e-a295-e1e889a9f2fe" />
<img width="265" height="601" alt="3" src="https://github.com/user-attachments/assets/2da093e2-b564-49bf-be7e-69d960c96ceb" />
<img width="276" height="590" alt="2" src="https://github.com/user-attachments/assets/d06a41b7-c0d8-47d6-9fee-518ede6f96d5" />
<img width="274" height="595" alt="1" src="https://github.com/user-attachments/assets/192b6578-4188-4109-ae30-57e80387911b" />
<img width="226" height="494" alt="0" src="https://github.com/user-attachments/assets/5fd2afce-f00d-4da7-b951-f7dfede57b25" />



---

## ✨ Features

### 🔐 Authentication

* Sign Up with Email & Password
* Sign In
* Secure Authentication using Firebase Auth
* Persistent Login Session
* Logout Functionality

### 💬 Real-Time Messaging

* Instant Message Delivery
* Real-Time Chat Updates
* One-to-One Conversations
* Message Timestamp Support
* Chat History Persistence

### 👤 User Management

* User Profile Creation
* User Search
* User Information Storage
* Profile Updates

### 🎨 User Experience

* Clean and Modern UI
* Responsive Design
* Smooth Navigation
* Reusable Components
* Loading & Error States

### 🏗️ Architecture

* Clean Architecture
* Feature-Based Structure
* Repository Pattern
* Dependency Injection
* SOLID Principles
* Separation of Concerns

### ⚡ State Management

* BLoC / Cubit
* Predictable State Flow
* Reactive UI Updates

---

## 🛠 Tech Stack

| Technology              | Purpose                    |
| ----------------------- | -------------------------- |
| Flutter                 | Cross-platform Development |
| Dart                    | Programming Language       |
| Firebase Authentication | User Authentication        |
| Cloud Firestore         | Real-Time Database         |
| Firebase Storage        | File & Image Storage       |
| BLoC/Cubit              | State Management           |
| Get It                  | Dependency Injection       |
| Clean Architecture      | Project Structure          |

---

## 📂 Project Structure

```text
lib/
│
├── core/
│   ├── errors/
│   ├── services/
│   ├── utils/
│   └── widgets/
│
├── features/
│   ├── auth/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── chat/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   └── profile/
│       ├── data/
│       ├── domain/
│       └── presentation/
│
└── main.dart
```

---

## 🔥 Firebase Integration

This project uses Firebase services including:

* Firebase Authentication
* Cloud Firestore
* Firebase Storage
* Firebase Core

Make sure to add your Firebase configuration files before running the application.

### Android

```text
android/app/google-services.json
```

### iOS

```text
ios/Runner/GoogleService-Info.plist
```

---

## 🚀 Getting Started

### Clone Repository

```bash
git clone https://github.com/MedhatSaleh123<img width="226" height="494" alt="0" src="https://github.com/user-attachments/assets/68432b0d-bd9d-45df-9e11-6feaf4b4ca0d" />
<img width="226" height="494" alt="0" src="https://github.com/user-attachments/assets/ffcd5c10-45e3-40dc-9dd3-6e32435bfbed" />
/ChatAppWithFirebase.git
```

### Navigate to Project

```bash
cd flutter-chat-app
```

### Install Dependencies

```bash
flutter pub get
```

### Run Project

```bash
flutter run
```

---

## 📱 Screens Included

✅ Splash Screen

✅ Login Screen

✅ Register Screen

✅ Home Screen

✅ Search Users Screen

✅ Chat Screen

✅ Profile Screen

---

## 🎯 Learning Objectives

This project demonstrates:

* Firebase Authentication Integration
* Real-Time Firestore Communication
* Clean Architecture Implementation
* Repository Pattern
* Dependency Injection
* Scalable Flutter Project Structure
* BLoC State Management
* Production-Level Code Organization

---

## 📈 Future Improvements

* Group Chats
* Voice Messages
* Video Calls
* Read Receipts
* Typing Indicators
* Push Notifications (FCM)
* Dark Mode
* Message Reactions
* Media Sharing

* ## 🎨 Design

The UI/UX design of this application is based on a modern messaging experience inspired by a professional Figma community design.

**Figma Design:**

https://www.figma.com/design/HOuF8iP9e8smDuYscSXqzB/Messaging---Chatbox-App-Design--Community-?node-id=1-4045

---

## 📂 Source Code

Explore the complete source code, architecture implementation, and Firebase integration on GitHub.

**GitHub Repository:**

https://github.com/MedhatSaleh123/ChatAppWithFirebase

---

## 🙌 Acknowledgments

Special thanks to the Figma community for providing the original design inspiration that helped shape the user experience of this application.

The project was built to demonstrate modern Flutter development practices including:

* Clean Architecture
* Firebase Authentication
* Cloud Firestore
* Real-Time Messaging
* BLoC/Cubit State Management
* Dependency Injection
* Scalable Project Structure

---

## ⭐ If You Like This Project

If you found this project helpful, please consider:

⭐ Starring the repository

🍴 Forking the project

📢 Sharing feedback or suggestions

Your support helps improve the project and motivates future development.

---

### 👨‍💻 Author

**Medhat Saleh**

GitHub:
https://github.com/MedhatSaleh123

Built with ❤️ using Flutter & Firebase.


## 🎨 Design</p>
