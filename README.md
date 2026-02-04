<p align="center">
  <img src="assets/screenshots/main-screenshots.png" alt="BachelorsPoint Banner" width="100%"/>
</p>

<h1 align="center">🍽️ BachelorsPoint</h1>

<p align="center">
  <strong>A Complete Mess Management Solution for Bachelors</strong>
</p>

<p align="center">
  <a href="#features">Features</a> •
  <a href="#screenshots">Screenshots</a> •
  <a href="#tech-stack">Tech Stack</a> •
  <a href="#getting-started">Getting Started</a> •
  <a href="#project-structure">Structure</a> •
  <a href="#contributing">Contributing</a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.2.5+-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter"/>
  <img src="https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black" alt="Firebase"/>
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart"/>
  <img src="https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web-green?style=for-the-badge" alt="Platform"/>
</p>

---

## 📸 Screenshots

<p align="center">
  <table>
    <tr>
      <td align="center">
        <img src="assets/screenshots/dashboard.png" alt="Dashboard" width="280"/>
        <br/>
        <sub><b>📊 Dashboard</b></sub>
      </td>
      <td align="center">
        <img src="assets/screenshots/bachelor-media-feed.png" alt="Social Feed" width="280"/>
        <br/>
        <sub><b>📱 Social Feed</b></sub>
      </td>
      <td align="center">
        <img src="assets/screenshots/food-ai.png" alt="AI Assistant" width="280"/>
        <br/>
        <sub><b>🤖 AI Assistant</b></sub>
      </td>
    </tr>
  </table>
</p>

---

## 🎬 Video Demo

<p align="center">
  <a href="assets/screenshots/video-presentation.mp4">
    <img src="assets/screenshots/main-screenshots.png" alt="Watch Video Demo" width="600"/>
  </a>
  <br/>
  <sub>👆 <b>Click to watch the full video presentation</b></sub>
</p>

> 📹 **Note:** To watch the video demo, clone the repository and open `assets/screenshots/video-presentation.mp4`, or download it directly from the repository.

---

## 🌟 About The Project

**BachelorsPoint** is a comprehensive mobile application designed to simplify meal and expense management for bachelors living together in shared accommodations (commonly known as "Mess" in South Asian countries). The app brings together financial tracking, social connectivity, and AI-powered health suggestions in one seamless platform.

Whether you're managing a mess, tracking your meals, or just want to connect with your roommates, BachelorsPoint has got you covered!

---

## ✨ Features

### 🏠 **Mess Management**
- **Create or Join a Mess** - Start your own mess and invite members, or join an existing one with credentials
- **Manager Dashboard** - Special privileges for mess managers to oversee all operations
- **Member Management** - Add, remove, and manage mess members easily
- **Real-time Sync** - All data synced in real-time across all members using Firebase

### 💰 **Financial Tracking**
- **Balance Tracking** - View your current balance and financial status
- **Deposit Management** - Track total deposits made by each member
- **Bazar (Grocery) Expenses** - Managers can add daily grocery expenses
- **Meal Rate Calculation** - Automatic calculation of meal rate based on total expenses and meals

### 🍽️ **Meal Management**
- **Add Daily Meals** - Log your meals with flexible options (0.5, 1, 2, etc.)
- **Meal Counter** - Quick increment/decrement meal count
- **Off Meal Option** - Mark yourself as "Off Meal" when not eating
- **Total Meal Tracking** - View your total meal count for the period

### 📱 **Social Media Feed**
- **Share Posts** - Share your thoughts, photos, and updates with mess members
- **Like & Comment** - Engage with posts from other members
- **User Profiles** - View and customize your profile
- **Real-time Updates** - Posts update instantly across all devices

### 🤖 **AI-Powered Suggestions**
- **Health Tips** - Get suggestions on healthy foods and eating habits
- **Exercise Recommendations** - Tips for exercises that help reduce stress
- **Mental Wellness** - Advice on staying mentally strong
- **Daily Food Plans** - Personalized food plan suggestions

### 🔐 **Authentication**
- **Email/Password Login** - Secure traditional authentication
- **Google Sign-In** - Quick and easy social login
- **Password Recovery** - Forgot password functionality
- **Secure Sessions** - Firebase Auth for secure user sessions

### 👤 **Profile Management**
- **Edit Profile** - Update your personal information and avatar
- **Change Password** - Secure password update functionality
- **Feedback System** - Submit feedback and suggestions
- **Account Settings** - Manage your account preferences

---

## 🛠️ Tech Stack

| Category | Technologies |
|----------|-------------|
| **Framework** | Flutter 3.2.5+ |
| **Language** | Dart |
| **Backend** | Firebase (Firestore, Auth, Storage) |
| **State Management** | Provider |
| **Local Storage** | Hive |
| **Authentication** | Firebase Auth, Google Sign-In |
| **UI/UX** | flutter_screenutil, flutter_animate, lottie |
| **Images** | cached_network_image, flutter_svg, image_picker |
| **Charts** | syncfusion_flutter_charts |
| **Ads** | google_mobile_ads |

---

## 📦 Dependencies

```yaml
dependencies:
  # Firebase Suite
  firebase_core: ^2.24.2
  cloud_firestore: ^4.14.0
  firebase_auth: ^4.16.0
  firebase_storage: ^11.6.0
  
  # Authentication
  google_sign_in: ^6.2.1
  
  # State Management
  provider: ^6.1.1
  
  # UI/UX
  flutter_screenutil: ^5.9.0
  flutter_animate: ^4.4.0
  animated_text_kit: ^4.2.2
  loading_animation_widget: ^1.2.0+4
  smooth_page_indicator: ^1.1.0
  shimmer: ^3.0.0
  lottie: ^3.0.0
  flutter_bounce: ^1.1.0
  
  # Utilities
  hive: ^2.2.3
  uuid: ^4.3.3
  intl: ^0.19.0
  fluttertoast: ^8.2.4
  
  # Media & Images
  flutter_svg: ^2.0.9
  image_picker: ^1.0.7
  cached_network_image: ^3.3.1
  dotted_border: ^2.1.0
  
  # Components
  calendar_date_picker2: ^0.5.3
  syncfusion_flutter_charts: ^24.1.47+2
  badges: ^3.1.2
  font_awesome_flutter: ^10.6.0
```

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (3.2.5 or higher)
- [Dart SDK](https://dart.dev/get-dart) (>=3.2.5 <4.0.0)
- [Firebase Project](https://console.firebase.google.com/) with Firestore, Auth, and Storage enabled
- Android Studio / VS Code with Flutter extensions
- An Android/iOS emulator or physical device

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/azizur-rahaman/bachelorspoint.git
   cd bachelorspoint
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase**
   - Create a new Firebase project at [Firebase Console](https://console.firebase.google.com/)
   - Enable Authentication (Email/Password and Google Sign-In)
   - Enable Cloud Firestore
   - Enable Firebase Storage
   - Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
   - Place them in the respective platform folders:
     - `android/app/google-services.json`
     - `ios/Runner/GoogleService-Info.plist`

4. **Run the application**
   ```bash
   flutter run
   ```

### Building for Production

```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS
flutter build ios --release
```

---

## 📁 Project Structure

```
bachelorspoint/
├── lib/
│   ├── config/                  # App configuration (themes, colors)
│   ├── models/                  # Data models
│   │   ├── ai_model.dart
│   │   ├── mess_model.dart
│   │   ├── notification_model.dart
│   │   ├── personal_info_model.dart
│   │   ├── post.dart
│   │   └── user_model.dart
│   ├── providers/               # State management (Provider)
│   │   ├── login_provider.dart
│   │   ├── mess_provider.dart
│   │   ├── user_provider.dart
│   │   └── ...
│   ├── resources/               # Backend methods & services
│   │   ├── auth_methods.dart
│   │   ├── firestore_methods.dart
│   │   ├── init_data.dart
│   │   └── storage_methods.dart
│   ├── screens/                 # UI screens
│   │   ├── authentication/      # Login, signup, registration
│   │   ├── social_media/        # Feed, posts, comments
│   │   ├── ai_view.dart
│   │   ├── dash_board_view.dart
│   │   ├── home_view.dart
│   │   ├── profile_view.dart
│   │   └── ...
│   ├── utils/                   # Utilities & constants
│   ├── widgets/                 # Reusable UI components
│   ├── firebase_options.dart    # Firebase configuration
│   └── main.dart                # App entry point
├── assets/
│   ├── fonts/                   # Custom fonts (Merriweather, Poppins)
│   ├── icons/                   # SVG icons
│   ├── images/                  # Image assets
│   ├── lottie/                  # Lottie animations
│   ├── ai_jsons/                # AI response templates
│   └── screenshots/             # App screenshots
├── android/                     # Android platform files
├── ios/                         # iOS platform files
├── web/                         # Web platform files
├── pubspec.yaml                 # Dependencies & configuration
└── README.md                    # This file
```

---

## 🧩 Key Components

### Data Models

| Model | Description |
|-------|-------------|
| `MessModel` | Stores mess information (name, ID, members, financial data) |
| `UserModel` | User profile data (name, email, avatar, mess association) |
| `Post` | Social feed post data |
| `PersonalInfoModel` | Extended user personal information |
| `NotificationModel` | In-app notification structure |

### Core Providers

| Provider | Purpose |
|----------|---------|
| `UserProvider` | Manages current user state |
| `MessProvider` | Handles mess-related state |
| `LoginProvider` | Authentication flow state |
| `PersonalInfoProvider` | User personal information state |

---

## 🔐 Firebase Setup

### Firestore Collections

```
├── users/                    # User profiles
│   └── {userId}/
├── mess/                     # Mess data
│   └── {messId}/
├── posts/                    # Social feed posts
│   └── {postId}/
└── notifications/            # User notifications
    └── {notificationId}/
```

### Security Rules (Example)

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    match /mess/{messId} {
      allow read, write: if request.auth != null;
    }
    match /posts/{postId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null;
    }
  }
}
```

---

## 🤝 Contributing

Contributions are what make the open source community such an amazing place to learn, inspire, and create. Any contributions you make are **greatly appreciated**.

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📝 Roadmap

- [ ] Push Notifications for meal reminders
- [ ] Monthly expense reports with charts
- [ ] Multi-language support
- [ ] Dark mode theme
- [ ] Export data to Excel/PDF
- [ ] Voice-activated meal logging
- [ ] Bill splitting calculator
- [ ] Automated backup system

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 👨‍💻 Author

<p align="center">
  <img src="https://github.com/azizur-rahaman.png" width="100" height="100" style="border-radius: 50%"/>
  <br/>
  <strong>Azizur Rahaman</strong>
  <br/>
  <a href="https://github.com/azizur-rahaman">GitHub</a> •
  <a href="https://www.linkedin.com/in/azizur-rahaman/">LinkedIn</a>
</p>

---

## 🙏 Acknowledgments

- [Flutter](https://flutter.dev/) - For the amazing cross-platform framework
- [Firebase](https://firebase.google.com/) - For the robust backend services
- [Font Awesome](https://fontawesome.com/) - For beautiful icons
- [Lottie](https://lottiefiles.com/) - For stunning animations
- [Syncfusion](https://www.syncfusion.com/) - For powerful chart components

---

<p align="center">
  Made with ❤️ by <a href="https://github.com/azizur-rahaman">Azizur Rahaman</a>
</p>

<p align="center">
  ⭐ Star this repo if you find it helpful!
</p>
