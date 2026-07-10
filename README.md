# 👨‍⚕️ CareSync - Telehealth Doctor Platform

<p align="center">
  <img src="https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?w=300" alt="CareSync Logo" width="120" style="border-radius: 24px;"/>
</p>

<h2 align="center">CareSync</h2>

<p align="center">
  <strong>A modern telehealth doctor platform built with Flutter featuring authentication, appointment management, WebRTC video consultations, and local session notes.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white" alt="Flutter Badge"/>
  <img src="https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white" alt="Dart Badge"/>
  <img src="https://img.shields.io/badge/Riverpod-2.5.1-000000?logo=flutter&logoColor=white" alt="Riverpod Badge"/>
  <img src="https://img.shields.io/badge/Hive-2.2.3-FFC107?logo=hive&logoColor=black" alt="Hive Badge"/>
  <img src="https://img.shields.io/badge/Material--3-Enabled-4285F4?logo=materialdesign&logoColor=white" alt="Material 3 Badge"/>
  <img src="https://img.shields.io/badge/WebRTC-Loopback-FF6F00?logo=webrtc&logoColor=white" alt="WebRTC Badge"/>
  <img src="https://img.shields.io/badge/Platform-Android%20%7C%20iOS-green" alt="Platforms Badge"/>
  <img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="License Badge"/>
</p>

---

## 📸 Project Preview

### Large Banner
<p align="center">
  <img src="https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?w=1000" alt="CareSync Telehealth Banner" width="100%" style="border-radius: 12px;"/>
</p>

### App Screen Mockups
<p align="center">
  <table>
    <tr>
      <td width="33.3%"><p align="center">🔑 Login Screen</p><br/><img src="https://images.unsplash.com/photo-1509822929063-6b6cfc9b42f2?w=300" alt="Login Mockup" style="border-radius: 8px;"/></td>
      <td width="33.3%"><p align="center">📊 Dashboard</p><br/><img src="https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=300" alt="Dashboard Mockup" style="border-radius: 8px;"/></td>
      <td width="33.3%"><p align="center">📅 Appointment List</p><br/><img src="https://images.unsplash.com/photo-1506784983877-45594efa4cbe?w=300" alt="Appointment Mockup" style="border-radius: 8px;"/></td>
    </tr>
    <tr>
      <td width="33.3%"><p align="center">📹 Video Consultation</p><br/><img src="https://images.unsplash.com/photo-1576091160550-2173dba999ef?w=300" alt="Video Call Mockup" style="border-radius: 8px;"/></td>
      <td width="33.3%"><p align="center">📝 Session Notes</p><br/><img src="https://images.unsplash.com/photo-1455390582262-044cdead277a?w=300" alt="Session Notes Mockup" style="border-radius: 8px;"/></td>
      <td width="33.3%"><p align="center">⚙️ Settings</p><br/><img src="https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=300" alt="Settings Mockup" style="border-radius: 8px;"/></td>
    </tr>
  </table>
</p>

---

## ✨ Features

- 🔑 **Authentication**: Secure email/password login using state restoration and local session recovery.
- 📊 **Appointment Dashboard**: Computes real-time statistics (active appointments, completed video sessions, and pending reviews).
- 👤 **Doctor Profile**: Display of active session profile cards with quick statistics.
- 📝 **Session Notes**: Fully searchable and sortable clinical board with local offline CRUD capabilities.
- 📦 **Hive Local Storage**: High-performance, reactive key-value database caching.
- 📹 **WebRTC Video Calling**: FaceTime-style video consultation using device camera, microphone, speaker, and connection fallback states.
- 📱 **Responsive UI**: Auto-scaling layout systems mapping accurately across a wide range of viewport sizes.
- ⚡ **Riverpod State Management**: Modern, reactive state updates and decoupled controller scopes.
- 🗺️ **Go Router Navigation**: Declarative app routing shell supporting persistent bottom navigation.
- 🎨 **Material 3**: Conforms to the latest design tokens including styled card systems, text styles, and inputs.
- 💡 **Modern Theme System**: Clean, premium Light Theme design system built for professional workspaces.
- 📦 **Reusable Components**: Modular building blocks (primary buttons, status chips, overlays, dialogues).
- 🛠️ **Error Handling**: Graceful network/camera permission dialog fallbacks and silent JNI WebRTC connection catches.
- 🎬 **Animations**: High-fidelity micro-interactions and transitions using `flutter_animate`.
- 🗂️ **Production Folder Structure**: Strict feature-first file layout.

---

## 🛠️ Tech Stack

| Technology | Purpose |
| :--- | :--- |
| **Flutter SDK** | Multi-platform application framework |
| **Dart** | Core programming language |
| **Riverpod** | Decoupled reactive state management |
| **Hive & Hive Flutter** | High-performance offline key-value database |
| **Go Router** | Declarative route navigation tree |
| **flutter_webrtc** | Real-time Peer-to-Peer media streams |
| **GetIt** | Service locator dependency injection |
| **Google Fonts** | Professional typography (Inter font-face) |
| **Flutter Animate** | Splash and transition micro-animations |
| **ScreenUtil** | Adaptive UI layout scaling |

---

## 🗂️ Folder Structure

```text
lib/
├── core/
│   ├── config/                  # Global system configuration and DI
│   │   └── dependency_injection.dart
│   ├── constants/               # Color variables and database keys
│   │   ├── app_colors.dart
│   │   └── app_constants.dart
│   ├── theme/                   # Material 3 light theme definition
│   │   └── app_theme.dart
│   ├── router/                  # GoRouter declarative routing structure
│   │   └── app_router.dart
│   ├── services/                # Local database (Hive) storage drivers
│   │   └── hive_service.dart
│   └── widgets/                 # Reusable multi-feature UI widgets
│       ├── primary_button.dart
│       ├── secondary_button.dart
│       ├── status_chip.dart
│       └── doctor_card.dart
│
└── features/                    # Feature modules (Feature-First pattern)
    ├── authentication/          # Logins, credentials state, profile management
    │   ├── models/
    │   ├── providers/
    │   ├── repositories/
    │   └── screens/
    ├── appointment/             # Today's lists, scheduler metrics computation
    │   ├── models/
    │   ├── providers/
    │   ├── repositories/
    │   └── screens/
    ├── notes/                   # Searchable board for clinical annotations
    │   ├── models/
    │   ├── providers/
    │   ├── repositories/
    │   └── screens/
    └── video_call/              # Video consultation screen and WebRTC engines
        ├── services/
        └── screens/
```

### Folder Explanations
*   `core/config`: Manages DI services registration using `GetIt` package.
*   `core/constants`: Holds core constants, like design color systems and local cache box keys.
*   `core/theme`: Sets up Material 3 specifications including custom text themes and input forms.
*   `core/router`: Handles route pathways including auth redirection loops.
*   `core/services`: Contains the raw database storage logic wrapper for Hive box operations.
*   `core/widgets`: Houses standard UI elements shared across multiple features.
*   `features/`: Modularized domain workspaces grouping models, screens, providers, and repositories by feature.

---

## 🏗️ Architecture

CareSync is designed around a clean, scalable **Feature-First Architecture** implementing a strict **Repository Pattern**:

```mermaid
graph TD
    Widget[Widgets / UI Layer] --> Provider[Riverpod Providers / State]
    Provider --> Repository[Repository Layer]
    Repository --> HiveService[Hive Service / Database]
    Repository --> WebRTC[WebRTC Core API]
```

### Key Pillars
- **Feature-First**: Organizes the project by features rather than file types, facilitating modular scaling.
- **Repository Pattern**: Abstract data retrieval logic. The repositories decide whether to get data from local Hive memory, ensuring code separation.
- **Riverpod**: State management framework decoupling business logic controllers (`StateNotifier`) from structural UI rendering.
- **Dependency Injection**: `GetIt` acts as the service locator registry, injecting services like `HiveService` where required.
- **Hive**: Blazing-fast key-value database storing structured JSON models.
- **Models**: Built using `Freezed` for immutability and compile-time data safety.

---

## 🔑 Mock Credentials

Authentication is fully simulated locally, making the app runnable out of the box without any network configuration:

*   **Email**: `doctor@caresync.com`
*   **Password**: `doctor123`

> [!NOTE]  
> The authentication flow is completely mocked. No external backend server configuration is required.

---

## 📹 WebRTC Integration

CareSync integrates low-latency audio/video calling using the `flutter_webrtc` package:

### Connection Structure
```text
[Local Doctor Video]  ─── (Local Loopback Loop) ───► [Remote Patient Video]
[RTCVideoRenderer]                                  [RTCVideoRenderer]
```

- **Permissions**: Prompts users at runtime for `Camera` and `Microphone` access.
- **Hardware Release**: Fully disposes of native streams (`_localStream.dispose()`) on exit to cleanly release the camera and microphone resources back to the operating system.
- **Testing**:
  1. Open the app on two devices (or two emulator instances).
  2. Join a video call from the appointment list.
  3. Toggle camera and microphone controls to verify stream track manipulation.
  4. Tap the **End Call** button to cleanly terminate the RTC peer connections.
  
> [!IMPORTANT]  
> The WebRTC signaling channel is fully simulated as a loopback on-device connection for developer assessment purposes.

---

## 📦 Hive Storage

CareSync uses separate offline Hive boxes for specialized storage categories:

1.  **`authBox`**: Persists the session's JWT token, logging doctor profile information, and "Remember Me" preferences.
2.  **`notesBox`**: Houses clinical notes entered by the doctor, persisting them as structured JSON objects.
3.  **`settingsBox`**: Stores user-level settings and app configurations.
4.  **`appointmentBox`**: Retains appointment schedules and updates status changes offline.

---

## 📦 Packages Used

| Package | Purpose | Version |
| :--- | :--- | :--- |
| **`flutter_riverpod`** | App state management and binding | `2.5.1` |
| **`go_router`** | App declarative routing tree | `^17.2.3` |
| **`hive_flutter`** | Fast offline key-value storage helper | `^1.1.0` |
| **`flutter_webrtc`** | Real-time Peer-to-Peer calling engine | `^1.5.2` |
| **`flutter_animate`** | High-fidelity micro-interactions | `^4.5.2` |
| **`flutter_screenutil`** | Adapting viewport elements | `^5.9.3` |
| **`freezed_annotation`** | Immutable JSON data structure compilation | `2.4.4` |

---

## 🚀 Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (v3.x or higher)
- [Android Studio](https://developer.android.com/studio) or [VS Code](https://code.visualstudio.com/)
- Git CLI

### Steps to Run
1.  **Clone the Repository**:
    ```bash
    git clone https://github.com/your-username/medilink.git
    cd medilink
    ```
2.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```
3.  **Build Generated Code**:
    ```bash
    flutter pub run build_runner build --delete-conflicting-outputs
    ```
4.  **Run the App**:
    ```bash
    flutter run
    ```

---

## 🔒 Permissions Configuration

### Android
Permissions are registered in `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.RECORD_AUDIO" />
<uses-permission android:name="android.permission.MODIFY_AUDIO_SETTINGS" />
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
```

### iOS
Add these keys to your `ios/Runner/Info.plist`:
```xml
<key>NSCameraUsageDescription</key>
<string>CareSync requires access to your camera to establish video telehealth calls.</string>
<key>NSMicrophoneUsageDescription</key>
<string>CareSync requires access to your microphone to capture audio during telehealth calls.</string>
```

---

## 📋 Developer Testing Guide

Follow these steps to verify all features:
1.  **Login**: Launch the app, enter `doctor@caresync.com` / `doctor123`, check *Remember Me*, and log in.
2.  **Explore Dashboard**: Verify dynamic counters adapt when updates occur.
3.  **Appointment Flow**: Open scheduling lists, choose a patient, and tap call.
4.  **Video Call**:
    - Allow camera/microphone runtime permissions.
    - Confirm background display shows patient image, and floating window displays active doctor video.
    - Toggle **Mute**, **Camera Off**, and check call status.
    - Terminate using the **End Call** button.
5.  **Offline Notes**: Open notes board, tap create note, write clinical annotations, and save.
6.  **Persistence Test**: Force close the app, launch it again. The app should auto-bypass login, restore the session, and your notes should remain intact.

---

## ⚙️ What is Mocked vs Production Ready

| Component | Status | Implementation Details |
| :--- | :--- | :--- |
| **Database** | **Production Ready** | Runs local Hive box engines |
| **State Management** | **Production Ready** | Decoupled Riverpod models |
| **Authentication** | **Mocked** | Simulated validation check against constants |
| **WebRTC Calling** | **Mocked Signaling** | Native camera frames routed to loopback connection |
| **Patient / Appt Data** | **Mocked** | Mock data populated to Hive on initial launch |

---

## 🔮 Future Improvements

1.  **Firebase Authentication**: Connect users to cloud user databases.
2.  **Production REST API**: Move mock lists to an active backend database.
3.  **Push Notifications**: Set up FCM notifications for incoming ringtone indicators.
4.  **Prescription Module**: Let doctors generate and export PDF prescription forms.
5.  **Calendar Syncing**: Integrate schedules with Google Calendar API.
6.  **Unit & Widget Testing**: Set up CI/CD pipeline automation check runs.

---

## 💎 Code Quality & Best Practices

- **SOLID Principles**: Focused class structures with single execution goals.
- **Clean Architecture**: Clean separation between raw database entities, repository translation interfaces, and the UI layer.
- **Repository Pattern**: Ensures logic scales clean regardless of the storage source.
- **Material 3**: Conforms perfectly to modern adaptive standard styles.
- **Error Safety**: Explicit JNI catches and permission wrappers prevent crashes.

---

## ⚡ Performance Optimizations

- **Const Constructors**: Minimizes rebuild triggers for static layout components.
- **Lazy Loading**: Offloads Hive reads to start sequentially.
- **Efficient Rebuilds**: Narrowly updates widgets using localized Riverpod selectors.
- **Optimized Video Rendering**: Recycles rendering surfaces instantly on call completion.

---

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

---

## 👤 Author

**CareSync Developer**
*   GitHub: [@developer](https://github.com/)
*   LinkedIn: [Developer Profile](https://linkedin.com/)
*   Email: [developer@caresync.com](mailto:developer@caresync.com)
