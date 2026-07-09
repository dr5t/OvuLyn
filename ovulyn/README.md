<h1 align="center">
  <br>
  <img src="assets/images/ovulyn.png" alt="OvuLyn Logo" width="200">
  <br>
  OvuLyn
  <br>
</h1>

<h4 align="center">The Premium, AI-Powered Cycle & Reproductive Health Companion</h4>

<p align="center">
  <a href="#about">About</a> •
  <a href="#features">Features</a> •
  <a href="#architecture">Architecture</a> •
  <a href="#getting-started">Getting Started</a> •
  <a href="#roadmap">Roadmap</a> •
  <a href="#license">License</a>
</p>

---

## 🌟 About

**OvuLyn** is not just another calendar-based period tracker. Built for the modern woman, it fuses stunning, dynamic glassmorphic aesthetics with the intelligence of **Google Generative AI (Gemini)**. OvuLyn understands natural language—meaning you can talk or write to the Luna AI companion exactly how you feel, and it structures that data into predictive, medical-grade cycle insights.

## ✨ Features

- **🧠 Luna AI Companion:** Log your daily mood and symptoms via voice or text. Luna parses it automatically.
- **📸 Vision-Powered Skin Analysis:** Upload a photo of a breakout, and Gemini 1.5 Pro will analyze hormonal skin changes relative to your cycle phase.
- **🩸 Predictive Cycle Engine:** Learns from historical variance to estimate ovulation, fertile windows, and future periods with high confidence.
- **🎨 Dynamic UI:** The entire app theme (colors, gradients, meshes) physically shifts depending on your current cycle phase (Follicular, Ovulation, Luteal, Menstrual).
- **🔒 Privacy First:** Strict Row Level Security (RLS) via Supabase. Explicit AI consent flags. GDPR-compliant automated data purging.
- **💑 Partner Mode (OvuPro):** Securely share real-time cycle status with a partner.

## 🏗 Architecture

OvuLyn utilizes a modern, serverless stack:

- **Frontend:** Flutter (Dart) targeting iOS, Android, and macOS.
- **Backend:** Supabase (PostgreSQL, GoTrue Auth, Storage).
- **AI Brain:** Google Generative AI (`gemini-1.5-flash` & `gemini-1.5-pro`).
- **Payments:** Razorpay *(Integration in progress)*.

*(For detailed system sequence diagrams and ER mappings, see the `docs/` folder).*

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (v3.24+)
- [Supabase Account](https://supabase.com/)
- [Google Gemini API Key](https://aistudio.google.com/)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/ovulyn.git
   cd ovulyn
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Environment Variables**
   Create a `.env` file in the root directory:
   ```env
   SUPABASE_URL=your_supabase_project_url_here
   SUPABASE_ANON_KEY=your_supabase_anon_public_key_here
   GEMINI_API_KEY=your_gemini_api_key_here
   RAZORPAY_KEY=your_razorpay_key_here
   ```

4. **Initialize Database**
   Run the SQL migration script located in `supabase/migrations/20260709_init.sql` inside your Supabase SQL Editor to set up tables and security policies.

5. **Run the App**
   ```bash
   flutter run
   ```

## 🗺 Roadmap

- **Phase 1:** Core Tracking, Luna AI Logging, Glassmorphic UI *(Completed)*
- **Phase 2:** Supabase Auth, Live Database Sync, Local Predictive Notifications *(Completed)*
- **Phase 3:** Razorpay Premium Subscription Gates, Wearable Integrations *(In Progress)*

## 📄 License

This project is proprietary and confidential. Unauthorized copying of this file, via any medium is strictly prohibited. 

---
<p align="center">Built with 💜 for women's health.</p>
