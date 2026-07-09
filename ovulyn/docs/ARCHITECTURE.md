# Architecture Document - OvuLyn

## 1. High-Level Architecture
OvuLyn utilizes a modern, serverless architecture that bridges a rich, native-feeling Flutter frontend with a highly scalable Supabase backend, augmented by Google's Generative AI infrastructure.

### 1.1 System Component Diagram
```mermaid
graph TD
    A[Flutter App iOS/Android/macOS] -->|REST / Real-time| B(Supabase Backend)
    A -->|REST API| C(Google Generative AI Gemini)
    A -->|Platform Channels| D[Native OS Integration Widgets/Notifications]
    
    B -->|PostgreSQL| E[(Database)]
    B -->|GoTrue| F[Authentication]
    B -->|Storage| G[User Media & Assets]
```

## 2. Frontend (Flutter)
- **Framework:** Flutter (Dart) targeting iOS, macOS, and Android.
- **State Management:** Provider-based state management tailored for minimal overhead and high reactivity (`ThemeProvider`, `CycleProvider`).
- **UI System:** Custom `OvulynTheme` extension built on Material 3, heavily utilizing glassmorphism (`BackdropFilter`), dynamic gradient meshes, and OS-native typography.
- **Localization:** `flutter_localizations` with `.arb` files for type-safe internationalization.

### 2.1 Folder Structure
The codebase is structured by feature inside `lib/` to promote modularity and clean separation of concerns:

```text
lib/
├── core/                   # Singleton services (AI, DB, Notifications)
│   ├── ai_service.dart
│   ├── supabase_client.dart
│   └── notification_engine.dart
├── l10n/                   # Localization files (.arb)
├── screens/                # Feature-based UI components
│   ├── auth/               # Login, Sign Up
│   ├── onboarding/         # Welcome, Profile Setup
│   ├── premium/            # OvuPro Subscription Walls
│   ├── wrapped/            # Cycle Wrapped UI
│   ├── founder/            # Internal Admin/Founder Dashboards
│   └── dashboard_screen.dart # Main user interface
├── theme/                  # Global styling and dynamic phase colors
├── utils/                  # Helper functions and constants
└── widgets/                # Reusable UI components (buttons, cards)
```

## 3. Backend (Supabase)
- **Database:** PostgreSQL.
- **Authentication:** GoTrue (Email/Password, Google, Apple SSO).
- **Security:** Extensive Row Level Security (RLS) policies enforcing user isolation.
- **Edge Functions:** Planned for automated background tasks (e.g., triggering prediction models, sending batched FCM notifications).

## 4. AI Integration (Gemini)
- **Provider:** Google Generative AI (`google_generative_ai` package).
- **Models:** 
  - `gemini-1.5-flash` for rapid text parsing, conversational insights, and journaling.
  - `gemini-1.5-pro` for vision-based tasks (e.g., Camera Skin Analysis).
- **Data Flow:** User inputs (text, voice transcripts, images) are sent directly to the Gemini API securely. Sensitive processing is ephemeral unless explicitly saved to Supabase.

### 4.1 AI Logging Sequence Diagram
This diagram outlines how a user's natural language input is parsed by Gemini and stored in the database.

```mermaid
sequenceDiagram
    participant User
    participant App as Flutter App
    participant Gemini as Google Generative AI
    participant DB as Supabase PostgreSQL

    User->>App: Logs symptom ("I feel exhausted and have cramps")
    App->>Gemini: Prompts AI to extract JSON metrics
    Gemini-->>App: Returns structured JSON (mood: exhausted, symptom: cramps)
    App->>DB: INSERT INTO cycle_logs
    DB-->>App: Acknowledges insert
    App-->>User: Updates Dashboard UI
```

## 5. Native OS Integration
- **Notifications:** `flutter_local_notifications` handling scheduled and immediate cycle alerts with custom channels.
- **Widgets:** `home_widget` plugin interfacing with native Swift (iOS/macOS) and Kotlin (Android) code to update home screen extensions with current cycle data.
- **Background Tasks:** `workmanager` for syncing predictions and checking AI triggers while the app is closed.
