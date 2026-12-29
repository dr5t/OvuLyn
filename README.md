<div align="center">
  <img src="assets/readme/hero-banner.svg" alt="OvuLyn — Know your cycle. Embrace your power." width="100%" />

  <br /><br />

  <p>
    <img src="assets/readme/badges/flutter.svg" alt="Flutter and Dart 3.11+" height="26" />
    <img src="assets/readme/badges/supabase.svg" alt="Supabase RLS Backend" height="26" />
    <img src="assets/readme/badges/gemini.svg" alt="Google Gemini 1.5 AI Engine" height="26" />
    <img src="assets/readme/badges/firebase.svg" alt="Firebase Cloud Messaging" height="26" />
    <img src="assets/readme/badges/razorpay.svg" alt="Razorpay Billing" height="26" />
    <img src="assets/readme/badges/platforms.svg" alt="Targets: iOS, Android, macOS, Web" height="26" />
    <img src="assets/readme/badges/status.svg" alt="Stage: Pre-Release" height="26" />
  </p>

  <p>
    <a href="#overview">Overview</a> &nbsp;&middot;&nbsp;
    <a href="#key-features">Features</a> &nbsp;&middot;&nbsp;
    <a href="#adaptive-cycle-themes">Themes</a> &nbsp;&middot;&nbsp;
    <a href="#architecture">Architecture</a> &nbsp;&middot;&nbsp;
    <a href="#getting-started">Getting Started</a> &nbsp;&middot;&nbsp;
    <a href="#roadmap">Roadmap</a> &nbsp;&middot;&nbsp;
    <a href="#documentation">Docs</a>
  </p>
</div>

---

## <img src="assets/readme/icons/overview.svg" width="22" height="22" align="absmiddle" alt="" />&nbsp; Overview

**OvuLyn** is a multi-platform reproductive health, cycle tracking, fertility, pregnancy, and wellness companion built with **Flutter**, **Supabase**, and **Google Gemini**.

Instead of a static calendar, OvuLyn pairs a phase-adaptive design system with multimodal AI workflows—supporting natural-language journaling, voice symptom extraction, and vision-based skin analysis—while isolating user health data with PostgreSQL Row Level Security (RLS).

> **Note:** OvuLyn is currently in **pre-release development**. Core UI flows (58 screens across 96 Dart files), the Supabase schema, phase-adaptive theming, Gemini service hooks, local notifications, and Razorpay checkout wiring are in place; several services include graceful mock fallbacks when API keys are omitted or on unsupported desktop/web platforms.

---

## <img src="assets/readme/icons/sparkles.svg" width="22" height="22" align="absmiddle" alt="" />&nbsp; Key Features

<table>
  <tr>
    <td width="50%" valign="top">
      <img src="assets/readme/icons/feat-luna.svg" width="40" height="40" align="left" alt="" />
      <strong>Luna AI Companion</strong><br />
      Conversational reproductive health guidance powered by <code>gemini-1.5-flash</code> with empathetic system instructions and medical disclaimers.
    </td>
    <td width="50%" valign="top">
      <img src="assets/readme/icons/feat-voice.svg" width="40" height="40" align="left" alt="" />
      <strong>Voice Symptom Logging</strong><br />
      Speech-to-text capture via <code>speech_to_text</code> paired with Gemini parsing to extract structured mood and cycle symptoms automatically.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="assets/readme/icons/feat-vision.svg" width="40" height="40" align="left" alt="" />
      <strong>Vision Skin Analysis</strong><br />
      Photo-based hormonal skin check-ins using <code>image_picker</code> and <code>gemini-1.5-pro</code> multimodal analysis with a 1&ndash;10 severity summary.
    </td>
    <td width="50%" valign="top">
      <img src="assets/readme/icons/feat-cycle.svg" width="40" height="40" align="left" alt="" />
      <strong>Predictive Cycle Engine</strong><br />
      Animated cycle ring, interactive <code>table_calendar</code> views, predictions hub, cycle replay, and confidence-scored period and ovulation records.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="assets/readme/icons/feat-journal.svg" width="40" height="40" align="left" alt="" />
      <strong>AI Journal Parsing</strong><br />
      Turns free-form daily reflections into structured mood, symptom list, and category metadata for faster longitudinal tracking.
    </td>
    <td width="50%" valign="top">
      <img src="assets/readme/icons/feat-partner.svg" width="40" height="40" align="left" alt="" />
      <strong>Partner Connect &amp; Couple Mode</strong><br />
      Dedicated invite, partner dashboard, and couple mode flows with role-scoped visibility concepts for shared cycle awareness.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="assets/readme/icons/feat-pregnancy.svg" width="40" height="40" align="left" alt="" />
      <strong>Pregnancy Mode</strong><br />
      Dedicated pregnancy dashboard and journey timeline experiences designed to transition beyond standard cycle tracking.
    </td>
    <td width="50%" valign="top">
      <img src="assets/readme/icons/feat-stories.svg" width="40" height="40" align="left" alt="" />
      <strong>Daily Editorial Stories</strong><br />
      Interactive story viewer and wellness module delivering bite-sized educational content alongside symptom trend insights.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="assets/readme/icons/feat-notify.svg" width="40" height="40" align="left" alt="" />
      <strong>Smart Alerts &amp; Background Sync</strong><br />
      Timezone-aware scheduled alerts (fertile window, luteal check-in, period onset) via <code>flutter_local_notifications</code>, FCM, and <code>workmanager</code>.
    </td>
    <td width="50%" valign="top">
      <img src="assets/readme/icons/feat-widget.svg" width="40" height="40" align="left" alt="" />
      <strong>Native Widgets &amp; Live Activities</strong><br />
      <code>home_widget</code> and <code>live_activities</code> integrations with an in-app widget preview screen for syncing cycle day and phase.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="assets/readme/icons/feat-wrapped.svg" width="40" height="40" align="left" alt="" />
      <strong>Achievements, Passport &amp; Wrapped</strong><br />
      Milestone badges, founder emblems, user passport screen, and a feature-flagged Annual Wrapped recap experience.
    </td>
    <td width="50%" valign="top">
      <img src="assets/readme/icons/feat-pro.svg" width="40" height="40" align="left" alt="" />
      <strong>OvuPro+ &amp; Razorpay Billing</strong><br />
      Theme Studio, premium upsell, gift code redemption, and Razorpay checkout (native on Android/iOS; simulated on web and desktop).
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="assets/readme/icons/feat-privacy.svg" width="40" height="40" align="left" alt="" />
      <strong>Trust Center &amp; Legal Suite</strong><br />
      Age verification, consent history, legal document viewer, safety center, transparency report, and secure token storage.
    </td>
    <td width="50%" valign="top">
      <img src="assets/readme/icons/feat-admin.svg" width="40" height="40" align="left" alt="" />
      <strong>Founder &amp; Ops Console</strong><br />
      Internal RBAC permission matrix, feature flags, kill switches, approvals, deployment rollback, gift code generator, and metrics screens.
    </td>
  </tr>
</table>

---

## <img src="assets/readme/icons/cycle-ring.svg" width="22" height="22" align="absmiddle" alt="" />&nbsp; Adaptive Cycle Themes

In adaptive mode, `ThemeProvider` dynamically shifts accent colors, glows, and chat bubble palettes across the four menstrual cycle phases defined in [`app_theme.dart`](ovulyn/lib/theme/app_theme.dart), using **Outfit** for display headings and **Inter** for body copy:

<div align="center">
  <img src="assets/readme/cycle-phases.svg" alt="Adaptive Cycle Phase Palettes: Menstrual, Follicular, Ovulatory, Luteal" width="100%" />
</div>

<br />

| Phase | Typical Days | Primary Token | Secondary Token | Adaptive Surface |
| :--- | :--- | :--- | :--- | :--- |
| **Menstrual** | D1 &ndash; D5 | `#673AB7` | `#D1C4E9` | Light `#FAFAFC` / Dark `#111827` |
| **Follicular** | D6 &ndash; D13 | `#8B5CF6` | `#DDD6FE` | Light `#FAFAFC` / Dark `#111827` |
| **Ovulatory** | D14 &ndash; D16 | `#F59E0B` | `#FDE68A` | Light `#FAFAFC` / Dark `#111827` |
| **Luteal** | D17 &ndash; D28 | `#EC4899` | `#FBCFE8` | Light `#FAFAFC` / Dark `#111827` |

---

## <img src="assets/readme/icons/palette.svg" width="22" height="22" align="absmiddle" alt="" />&nbsp; Theme Studio (OvuPro+)

OvuLyn defines eight custom `PremiumTheme` presets in [`theme_provider.dart`](ovulyn/lib/core/theme_provider.dart) and [`app_theme.dart`](ovulyn/lib/theme/app_theme.dart), paired with bespoke brand artwork inside `ovulyn/assets/images/`:

<div align="center">
  <table>
    <tr>
      <td align="center" width="25%">
        <img src="ovulyn/assets/images/ovulyn-lavender.png" width="140" alt="Lavender Dreams" /><br />
        <strong>Lavender Dreams</strong><br />
        <code>#B084FF</code>
      </td>
      <td align="center" width="25%">
        <img src="ovulyn/assets/images/blossom-logo.png" width="140" alt="Sakura Bloom" /><br />
        <strong>Sakura Bloom</strong><br />
        <code>#FF9ECF</code>
      </td>
      <td align="center" width="25%">
        <img src="ovulyn/assets/images/rose-garden.png" width="140" alt="Rose Garden" /><br />
        <strong>Rose Garden</strong><br />
        <code>#FF6B9A</code>
      </td>
      <td align="center" width="25%">
        <img src="ovulyn/assets/images/galaxy.png" width="140" alt="Cosmic Galaxy" /><br />
        <strong>Cosmic Galaxy</strong><br />
        <code>#7C5CFF</code>
      </td>
    </tr>
    <tr>
      <td align="center" width="25%">
        <img src="ovulyn/assets/images/midnight-aurora.png" width="140" alt="Midnight Aurora" /><br />
        <strong>Midnight Aurora</strong><br />
        <code>#9A6DFF</code>
      </td>
      <td align="center" width="25%">
        <img src="ovulyn/assets/images/winter-frost.png" width="140" alt="Winter Frost" /><br />
        <strong>Winter Frost</strong><br />
        <code>#9ED8FF</code>
      </td>
      <td align="center" width="25%">
        <img src="ovulyn/assets/images/sun.png" width="140" alt="Sunflower Glow" /><br />
        <strong>Sunflower Glow</strong><br />
        <code>#FFD54A</code>
      </td>
      <td align="center" width="25%">
        <img src="assets/readme/theme-ocean-mist.svg" width="140" alt="Ocean Mist" /><br />
        <strong>Ocean Mist</strong><br />
        <code>#4FDFFF</code>
      </td>
    </tr>
  </table>
</div>

<sub><em>Ocean Mist is represented above with a vector swatch matching its code-defined palette; all other tiles render the actual launcher artwork from <code>ovulyn/assets/images/</code>.</em></sub>

---

## <img src="assets/readme/icons/architecture.svg" width="22" height="22" align="absmiddle" alt="" />&nbsp; Architecture

OvuLyn uses a serverless client architecture centered on a single Flutter codebase communicating with Supabase (PostgreSQL + Auth + RLS), Google Generative AI, and native OS services:

<div align="center">
  <img src="assets/readme/architecture-diagram.svg" alt="OvuLyn System Architecture Diagram" width="100%" />
</div>

<br />

### Database Schema (`ovulyn/supabase/migrations/20260709_init.sql`)

| Table | Purpose | Security & Triggers |
| :--- | :--- | :--- |
| `public.users` | Profile linked to `auth.users` (`email`, `username`, `subscription_tier`, `is_active`) | RLS scoped to `auth.uid() = id`; auto-inserted via `handle_new_user()` trigger |
| `public.cycle_logs` | Daily entries (`log_date`, `flow_intensity` 0&ndash;5, `symptoms` JSONB, `moods` JSONB, `ai_notes`) | RLS scoped to `auth.uid() = user_id` (select & insert) |
| `public.predictions` | Stored forecasts (`predicted_period_start`, `predicted_period_end`, `predicted_ovulation`, `confidence_score`) | RLS scoped to `auth.uid() = user_id` (select) |

---

## <img src="assets/readme/icons/layers.svg" width="22" height="22" align="absmiddle" alt="" />&nbsp; Tech Stack

| Layer | Technologies & Packages |
| :--- | :--- |
| **Client & UI** | Flutter (Dart `^3.11.1`), Material 3, custom `OvulynTheme` extension, `google_fonts` (`Outfit`, `Inter`), `table_calendar`, `cupertino_icons` |
| **State & Localization** | `provider` (`^6.1.5+1`), `flutter_localizations`, `intl` (`^0.20.0`), ARB strings (`ovulyn/lib/l10n/app_en.arb`) |
| **Backend & Database** | `supabase_flutter` (`^2.16.0`), PostgreSQL with Row Level Security, GoTrue Auth |
| **Generative AI** | `google_generative_ai` (`^0.4.7`) &mdash; `gemini-1.5-flash` (chat, voice, journal) and `gemini-1.5-pro` (skin vision) |
| **Notifications & Tasks** | `firebase_core` (`^4.11.0`), `firebase_messaging` (`^16.4.1`), `flutter_local_notifications` (`^22.0.1`), `timezone`, `flutter_timezone`, `workmanager` |
| **Device & Extensions** | `home_widget` (`^0.9.3`), `live_activities` (`^2.4.9`), `speech_to_text` (`^7.4.0`), `image_picker` (`^1.2.3`), `device_info_plus` |
| **Security & Storage** | `flutter_secure_storage` (`^10.3.1`), `shared_preferences` (`^2.5.5`), `flutter_dotenv` (`^6.0.1`) |
| **Payments** | `razorpay_flutter` (`^1.4.5`) &mdash; native checkout on Android & iOS; mock simulation on Web, macOS, Windows, Linux |

---

## <img src="assets/readme/icons/rocket.svg" width="22" height="22" align="absmiddle" alt="" />&nbsp; Getting Started

### Prerequisites

- **Flutter SDK** compatible with Dart `^3.11.1`
- A **[Supabase](https://supabase.com/)** project
- A **[Google AI Studio](https://aistudio.google.com/)** Gemini API key *(optional for UI exploration &mdash; mock fallbacks are built in)*
- A **[Razorpay](https://razorpay.com/)** test key *(optional, for Android/iOS checkout testing)*

### 1. Clone and install dependencies

The Flutter project lives in the [`ovulyn/`](ovulyn/) subdirectory:

```bash
git clone https://github.com/dr5t/OvuLyn.git
cd OvuLyn/ovulyn
flutter pub get
```

### 2. Configure environment variables

Edit `ovulyn/.env` (see [`ovulyn/.env.template`](ovulyn/.env.template) for reference):

```env
SUPABASE_URL=your_supabase_project_url_here
SUPABASE_ANON_KEY=your_supabase_anon_public_key_here
GEMINI_API_KEY=your_gemini_api_key_here
RAZORPAY_KEY=your_razorpay_key_here
```

> **Security Reminder:** `ovulyn/pubspec.yaml` bundles `.env` as a Flutter asset. Keep only placeholder values in version control and never commit real credentials or live payment keys. For production builds, move AI calls behind a backend proxy or Supabase Edge Function.

### 3. Initialize the Supabase database

Run [`ovulyn/supabase/migrations/20260709_init.sql`](ovulyn/supabase/migrations/20260709_init.sql) in your Supabase **SQL Editor** to create `users`, `cycle_logs`, `predictions`, Row Level Security policies, and the signup trigger.

### 4. Run the application

```bash
flutter run
```

Flavor entrypoints are also provided at `lib/main_dev.dart`, `lib/main_staging.dart`, and `lib/main_prod.dart` (e.g., `flutter run -t lib/main_dev.dart`).

### Platform Support Matrix

| Platform | Target Folder | App Build | Razorpay Checkout |
| :--- | :--- | :--- | :--- |
| **Android** | `ovulyn/android/` | Supported | Native SDK |
| **iOS** | `ovulyn/ios/` | Supported | Native SDK |
| **macOS** | `ovulyn/macos/` | Supported (min target 11.0) | Simulated mock |
| **Web** | `ovulyn/web/` | Supported | Simulated mock |
| **Windows** | `ovulyn/windows/` | Scaffold present | Simulated mock |
| **Linux** | `ovulyn/linux/` | Scaffold present | Simulated mock |

---

## <img src="assets/readme/icons/folder.svg" width="22" height="22" align="absmiddle" alt="" />&nbsp; Project Structure

```text
OvuLyn/
├── assets/readme/                # Custom SVG banner, diagrams, badges & icon set
├── docs/                         # High-level PRD & visual design system spec
├── extracted/                    # Early UI/UX exploration mockups (reference only)
├── CHANGELOG.md
├── ROADMAP.md
├── SECURITY.md
└── ovulyn/                       # Flutter application root
    ├── assets/images/            # Brand logos, theme artwork & milestone badges
    ├── docs/                     # Architecture, DB schema, API & operations docs
    ├── supabase/migrations/      # PostgreSQL schema & RLS policies (20260709_init.sql)
    ├── lib/
    │   ├── core/                 # Services: AI, Supabase, Notifications, Razorpay, Theme
    │   │   └── models/           # Domain models (cycle phase, mood, companion, badges)
    │   ├── l10n/                 # Localization resources (.arb & generated delegates)
    │   ├── screens/              # 58 feature screens (auth, onboarding, AI, partner,
    │   │                         #   pregnancy, premium, legal, founder, wrapped, settings)
    │   ├── theme/                # AppTheme & OvulynTheme ThemeExtension
    │   ├── widgets/              # CycleRing, CyclePlanet, MoodAtmosphere, SymptomsGrid
    │   ├── main.dart             # Primary entrypoint (loads .env, Supabase, AI, alerts)
    │   ├── main_dev.dart         # Dev environment config
    │   ├── main_staging.dart     # Staging environment config
    │   └── main_prod.dart        # Production environment config
    ├── android/ ios/ macos/ web/ windows/ linux/
    └── pubspec.yaml
```

---

## <img src="assets/readme/icons/shield.svg" width="22" height="22" align="absmiddle" alt="" />&nbsp; Privacy &amp; Security

- **Database Isolation:** All tables in `20260709_init.sql` enable PostgreSQL Row Level Security scoped to `auth.uid()`.
- **Local Token Protection:** Auth tokens, refresh tokens, and device IDs use `flutter_secure_storage` via [`secure_storage_service.dart`](ovulyn/lib/core/secure_storage_service.dart).
- **In-App Governance:** Includes age verification (COPPA 13+ gate), legal consent history, safety center, and transparency report screens.
- **Accessibility Guard:** [`main.dart`](ovulyn/lib/main.dart) clamps system text scaling between `1.0x` and `1.5x` to preserve legibility without overflowing layouts.
- **Vulnerability Disclosure:** Please do not disclose security issues publicly. See [`SECURITY.md`](SECURITY.md) for reporting instructions (`security@ovulyn.com`).

---

## <img src="assets/readme/icons/map.svg" width="22" height="22" align="absmiddle" alt="" />&nbsp; Roadmap

<table>
  <tr>
    <th>Status</th>
    <th>Phase</th>
    <th>Scope</th>
  </tr>
  <tr>
    <td align="center"><img src="assets/readme/icons/check-circle.svg" width="20" height="20" alt="Completed" /></td>
    <td><strong>Phase 1 &mdash; Foundation</strong></td>
    <td>Auth &amp; onboarding flows, age verification, core tracking UI, calendar, symptom &amp; mood logging, adaptive 4-phase themes</td>
  </tr>
  <tr>
    <td align="center"><img src="assets/readme/icons/check-circle.svg" width="20" height="20" alt="Completed" /></td>
    <td><strong>Phase 2 &mdash; Intelligence &amp; Sync</strong></td>
    <td>Supabase schema &amp; RLS, Gemini chat/voice/journal/vision hooks, predictive local notifications, stories viewer, community &amp; wellness screens</td>
  </tr>
  <tr>
    <td align="center"><img src="assets/readme/icons/progress-circle.svg" width="20" height="20" alt="In Progress" /></td>
    <td><strong>Phase 3 &mdash; Personalization &amp; Billing</strong></td>
    <td>OvuPro+ Razorpay integration, Theme Studio (8 presets wired, 15+ planned), Pregnancy Mode suite, native widgets &amp; live backend hardening</td>
  </tr>
  <tr>
    <td align="center"><img src="assets/readme/icons/planned-circle.svg" width="20" height="20" alt="Planned" /></td>
    <td><strong>Phase 4 &mdash; Connected Ecosystem</strong></td>
    <td>Backend AI proxy / Edge Functions, wearable sync (HealthKit / Google Fit), doctor-ready PDF exports, live Cycle Planet &amp; Partner Connect+</td>
  </tr>
</table>

<p><sub><img src="assets/readme/icons/check-circle.svg" width="14" height="14" align="absmiddle" alt="" />&nbsp; Implemented &nbsp;&nbsp; <img src="assets/readme/icons/progress-circle.svg" width="14" height="14" align="absmiddle" alt="" />&nbsp; In Progress &nbsp;&nbsp; <img src="assets/readme/icons/planned-circle.svg" width="14" height="14" align="absmiddle" alt="" />&nbsp; Planned &nbsp;&mdash;&nbsp; see <a href="ROADMAP.md"><code>ROADMAP.md</code></a> for full details.</sub></p>

---

## <img src="assets/readme/icons/book.svg" width="22" height="22" align="absmiddle" alt="" />&nbsp; Documentation

| Document | Summary |
| :--- | :--- |
| [`docs/PRD.md`](docs/PRD.md) | High-level product requirements document |
| [`docs/DESIGN_SYSTEM.md`](docs/DESIGN_SYSTEM.md) | 5-layer parallax, Cycle Planet, custom iconography & motion spec |
| [`ovulyn/docs/ARCHITECTURE.md`](ovulyn/docs/ARCHITECTURE.md) | System component diagram, Flutter layout & AI sequence flow |
| [`ovulyn/docs/DATABASE_SCHEMA.md`](ovulyn/docs/DATABASE_SCHEMA.md) | ER diagram, table definitions, RLS & retention strategy |
| [`ovulyn/docs/API_INTEGRATIONS.md`](ovulyn/docs/API_INTEGRATIONS.md) | Supabase, Gemini, FCM & planned third-party integrations |
| [`ovulyn/docs/BRAND_ASSETS.md`](ovulyn/docs/BRAND_ASSETS.md) | Brand identity, domain & store launch checklist |
| [`ROADMAP.md`](ROADMAP.md) &middot; [`CHANGELOG.md`](CHANGELOG.md) | Release phases and notable changes |
| [`SECURITY.md`](SECURITY.md) | Vulnerability reporting policy & compliance scope |

<details>
  <summary><strong>Operational &amp; Internal Docs</strong></summary>
  <ul>
    <li><a href="ovulyn/docs/PRD.md"><code>ovulyn/docs/PRD.md</code></a> &mdash; Application-level PRD</li>
    <li><a href="ovulyn/docs/ADMIN_SOP.md"><code>ovulyn/docs/ADMIN_SOP.md</code></a> &mdash; Administrative standard operating procedures</li>
    <li><a href="ovulyn/docs/INCIDENT_RESPONSE.md"><code>ovulyn/docs/INCIDENT_RESPONSE.md</code></a> &mdash; Incident response playbook</li>
    <li><a href="ovulyn/docs/SUPPORT_GUIDELINES.md"><code>ovulyn/docs/SUPPORT_GUIDELINES.md</code></a> &mdash; Support handling guidelines</li>
  </ul>
</details>

---

## <img src="assets/readme/icons/scale.svg" width="22" height="22" align="absmiddle" alt="" />&nbsp; Status &amp; License

- **Stage:** Pre-release / active development (`publish_to: 'none'`)
- **License:** Proprietary &mdash; All Rights Reserved (no open-source license has been granted)
- **Contributions:** Not currently accepting external pull requests; please open an issue only after the repository is made public for bug reports or feedback.

<br />

<div align="center">
  <img src="assets/readme/footer-wave.svg" alt="OvuLyn" width="100%" />
</div>
