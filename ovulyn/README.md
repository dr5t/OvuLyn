<div align="center">
  <img src="../assets/readme/hero-banner.svg" alt="OvuLyn — Know your cycle. Embrace your power." width="100%" />

  <br /><br />

  <p>
    <a href="#about">About</a> &nbsp;&middot;&nbsp;
    <a href="#features">Features</a> &nbsp;&middot;&nbsp;
    <a href="#architecture">Architecture</a> &nbsp;&middot;&nbsp;
    <a href="#getting-started">Getting Started</a> &nbsp;&middot;&nbsp;
    <a href="#roadmap">Roadmap</a> &nbsp;&middot;&nbsp;
    <a href="#license">License</a>
  </p>
</div>

> For the full repository overview, Theme Studio gallery, and documentation index, see the [root README](../README.md).

---

## <img src="../assets/readme/icons/overview.svg" width="20" height="20" align="absmiddle" alt="" />&nbsp; About

**OvuLyn** is a Flutter-based reproductive health and cycle tracking application powered by **Google Generative AI (Gemini)** and **Supabase**. It translates natural-language voice, journal, and image inputs into structured wellness logs while shifting its interface across each menstrual cycle phase.

---

## <img src="../assets/readme/icons/sparkles.svg" width="20" height="20" align="absmiddle" alt="" />&nbsp; Features

- <img src="../assets/readme/icons/feat-luna.svg" width="22" height="22" align="absmiddle" alt="" /> **Luna AI Companion:** Conversational cycle support via `gemini-1.5-flash` with built-in mock fallback when no API key is configured.
- <img src="../assets/readme/icons/feat-voice.svg" width="22" height="22" align="absmiddle" alt="" /> **Voice &amp; Journal Parsing:** Speech-to-text capture and free-form journal analysis into structured moods, symptoms, and categories.
- <img src="../assets/readme/icons/feat-vision.svg" width="22" height="22" align="absmiddle" alt="" /> **Vision Skin Analysis:** Hormonal breakout assessment powered by `gemini-1.5-pro`.
- <img src="../assets/readme/icons/feat-cycle.svg" width="22" height="22" align="absmiddle" alt="" /> **Adaptive Cycle UI:** Four-phase color palettes (Menstrual, Follicular, Ovulatory, Luteal) plus eight custom OvuPro+ Theme Studio presets.
- <img src="../assets/readme/icons/feat-privacy.svg" width="22" height="22" align="absmiddle" alt="" /> **Privacy First:** Supabase PostgreSQL Row Level Security (`auth.uid()`), `flutter_secure_storage`, age verification, and consent history screens.
- <img src="../assets/readme/icons/feat-partner.svg" width="22" height="22" align="absmiddle" alt="" /> **Partner Mode:** Dedicated invite, partner dashboard, and couple mode screens.

---

## <img src="../assets/readme/icons/architecture.svg" width="20" height="20" align="absmiddle" alt="" />&nbsp; Architecture

<div align="center">
  <img src="../assets/readme/architecture-diagram.svg" alt="OvuLyn System Architecture" width="100%" />
</div>

- **Frontend:** Flutter (Dart `^3.11.1`) targeting iOS, Android, macOS, Web, Windows, and Linux.
- **Backend:** Supabase (PostgreSQL, GoTrue Auth, RLS policies).
- **AI Engine:** Google Generative AI (`gemini-1.5-flash` &amp; `gemini-1.5-pro`).
- **Payments:** Razorpay (`razorpay_flutter` &mdash; native on Android/iOS; simulated mock on Web and desktop).

Detailed architecture, schema, and integration docs live in [`docs/`](docs/).

---

## <img src="../assets/readme/icons/rocket.svg" width="20" height="20" align="absmiddle" alt="" />&nbsp; Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) compatible with Dart `^3.11.1`
- [Supabase Account](https://supabase.com/)
- [Google AI Studio Gemini API Key](https://aistudio.google.com/) *(optional for local UI preview)*

### Setup

```bash
git clone https://github.com/dr5t/OvuLyn.git
cd OvuLyn/ovulyn
flutter pub get
```

Update `.env` (see [`.env.template`](.env.template)):

```env
SUPABASE_URL=your_supabase_project_url_here
SUPABASE_ANON_KEY=your_supabase_anon_public_key_here
GEMINI_API_KEY=your_gemini_api_key_here
RAZORPAY_KEY=your_razorpay_key_here
```

Run [`supabase/migrations/20260709_init.sql`](supabase/migrations/20260709_init.sql) in the Supabase SQL Editor, then launch:

```bash
flutter run
```

---

## <img src="../assets/readme/icons/map.svg" width="20" height="20" align="absmiddle" alt="" />&nbsp; Roadmap

- <img src="../assets/readme/icons/check-circle.svg" width="16" height="16" align="absmiddle" alt="" /> **Phase 1:** Core tracking UI, onboarding, Luna AI hooks, adaptive themes *(Completed)*
- <img src="../assets/readme/icons/check-circle.svg" width="16" height="16" align="absmiddle" alt="" /> **Phase 2:** Supabase schema &amp; RLS, cycle repository, predictive local notifications *(Completed)*
- <img src="../assets/readme/icons/progress-circle.svg" width="16" height="16" align="absmiddle" alt="" /> **Phase 3:** Razorpay OvuPro+ billing, backend AI proxy, wearable integrations *(In Progress)*

---

## <img src="../assets/readme/icons/scale.svg" width="20" height="20" align="absmiddle" alt="" />&nbsp; License

This project is proprietary and confidential. Unauthorized copying or redistribution, via any medium, is prohibited. All Rights Reserved.
