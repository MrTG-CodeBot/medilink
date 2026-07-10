# CareSync - Telehealth Doctor Platform

CareSync is a production-ready, enterprise-grade Flutter application designed for doctors to manage schedules, clinical session notes, and low-latency secure WebRTC video calls. 

This application features a highly polished design conforming to Material 3 design systems, structured layout guidelines, adaptive sizing, dynamic statistics, and complete offline persistence.

---

## Technical Stack & Packages

CareSync leverages industry-standard patterns and modern packages:

*   **State Management**: `flutter_riverpod` (v2.x) - clean provider segregation, state notifiers, and reactive updates.
*   **Navigation**: `go_router` (v17.x) - declarative routing tree supporting splash screens, auth redirects, and persistent Shell navigation bars.
*   **Local Database**: `hive` & `hive_flutter` - fast offline key-value storage for clinical notes, active auth sessions, dark mode states, and status changes.
*   **Dependency Injection**: `get_it` - service locator configuration.
*   **Models**: `freezed` & `json_serializable` - compilation of immutable models and serialization adapters.
*   **Video Calling**: `flutter_webrtc` - real-time media streams and P2P communication connections.
*   **Animations**: `flutter_animate` - high-fidelity splash screen micro-interactions.
*   **Responsive Scaling**: `flutter_screenutil` - adaptive scaling for screens, fonts, and borders.
*   **Theme & Styling**: Material 3 theme configurations in Light and Dark modes with custom extensions.
*   **Fonts**: Google Fonts `Inter`.

---

## Architecture & Folder Structure

CareSync uses the **Feature-First Architecture** combined with a robust **Repository Pattern**. Business logic is entirely separated from widgets to ensure high scalability.

```text
lib/
├── core/
│   ├── config/
│   │   └── dependency_injection.dart       # GetIt services register
│   ├── constants/
│   │   ├── app_colors.dart                 # Color palette variables
│   │   └── app_constants.dart              # Global settings and keys
│   ├── theme/
│   │   └── app_theme.dart                  # Material 3 light/dark themes
│   ├── router/
│   │   └── app_router.dart                 # GoRouter routing tree
│   ├── services/
│   │   └── hive_service.dart               # Hive DB boxes wrapper
│   └── widgets/                            # Global reusable widgets
│       ├── primary_button.dart
│       ├── secondary_button.dart
│       ├── status_chip.dart
│       ├── doctor_card.dart
│       ├── patient_card.dart
│       ├── statistic_card.dart
│       ├── empty_state.dart
│       ├── search_field.dart
│       ├── custom_text_field.dart
│       ├── section_header.dart
│       ├── bottom_navigation.dart          # Persistent Bottom Navigation Shell
│       ├── confirmation_dialog.dart
│       └── loading_overlay.dart
│
└── features/                               # Feature-First isolated modules
    ├── authentication/
    │   ├── models/                         # Doctor & AuthSession models
    │   ├── providers/                      # Riverpod AuthNotifier
    │   ├── repositories/                   # Offline credential storage repo
    │   └── screens/                        # Splash and Login screens
    │
    ├── appointment/
    │   ├── models/                         # Appointment model & status enum
    │   ├── providers/                      # Riverpod scheduler stats notifier
    │   ├── repositories/                   # Hive appointment persistence repo
    │   └── screens/                        # Schedule list page
    │
    ├── notes/
    │   ├── models/                         # SessionNote model
    │   ├── providers/                      # Riverpod CRUD notifier
    │   ├── repositories/                   # Hive clinical notes CRUD repo
    │   └── screens/                        # Searchable & sortable board
    │
    └── video_call/
        ├── services/                       # WebRTC local loopback manager
        └── screens/                        # FaceTime-style calling screen
```

---

## Core Features & Mechanics

### 1. Splash & Auth Flow
*   **Logo Animation**: The logo fades, scales, and runs a shimmer on start.
*   **Session Recovery**: Hive checks the `authBox` for existing credentials. If found, it routes directly to the Dashboard. Otherwise, it presents the Login screen.
*   **Validation**: The login form runs regular expression checks for email formatting and requires at least 6 characters for the password.
*   **Remember Me**: Persists the doctor's email across app restarts.
*   **Mock Credentials**:
    *   **Email**: `doctor@caresync.com`
    *   **Password**: `doctor123`

### 2. Stats Dashboard
*   Greets the doctor and computes statistics dynamically based on Hive-stored appointments:
    *   **Today's Schedule**: Total active appointments.
    *   **Completed Sessions**: Dynamic counter that increments automatically when a video call is successfully finished.
    *   **Pending Action**: Count of unconfirmed appointments.
    *   **Cancelled**: Count of cancelled appointments.
*   Quick actions navigate seamlessly across tabs.

### 3. Interactive Schedule
*   Lists all mock appointments (starting with Emma Wilson).
*   Supports live state transitions:
    *   **Unconfirmed**: Shows "Cancel Appointment", triggering a `ConfirmationDialog` to mark it cancelled in Hive and update the dashboard.
    *   **Confirmed**: Shows "Start Video Call", routing to the WebRTC video screen.
    *   **Cancelled**: Disables actions.

### 4. Clinical Session Notes
*   **Full CRUD**: Doctors can add new patient notes, edit descriptions, or delete logs (with a deletion prompt).
*   **Search**: Performs realtime text filtering on note titles and descriptions.
*   **Sort**: Toggles ascending and descending sorting by date.

### 5. WebRTC Low-Latency Loopback Calling
*   **Real WebRTC connection**: Uses `RTCPeerConnection` for local and remote streams on the same device. It establishes SDP offer-answer handshakes and gathers ICE candidates.
*   **Media Controls**: Includes microphone toggle (mute/unmute), camera toggle, switch camera (front/back), and speakerphone toggles.
*   **FaceTime Layout**: Displays fullscreen remote camera feed with a top-right floating local camera preview card.
*   **Simulator Safe**: Integrates try-catch blocks to catch camera exceptions on Android virtual machines (e.g. Android Emulator/Simulator) and falls back to a clean calling overlay without crashing.

---

## Setup & Running Instructions

### Prerequisites
Make sure you have Flutter SDK installed (3.35.x stable or newer compatible) and a physical device or emulator/simulator connected.

### Installation

1.  Clone the repository and enter the directory.
2.  Install dependencies:
    ```bash
    flutter pub get
    ```
3.  Run code generation to compile files (precompiled outputs are already checked in, but you can re-run if modifying models):
    ```bash
    flutter pub run build_runner build --delete-conflicting-outputs
    ```
4.  Run the application:
    ```bash
    flutter run
    ```

---

## Permissions Setup

The app requires camera and microphone permissions to run the WebRTC call.

### Android
Permissions are registered in `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.RECORD_AUDIO" />
<uses-permission android:name="android.permission.MODIFY_AUDIO_SETTINGS" />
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

## Future Roadmap

1.  **Production Peer-to-Peer**: Replace the loopback service with a production signaling server using WebSocket connections and coturn STUN/TURN services.
2.  **Push Notifications**: Add FCM notifications for incoming telehealth call ringtones.
3.  **PDF Exports**: Enable clinical note PDF rendering for print-ready clinical summaries.

---

## License

This project is licensed under the MIT License.
