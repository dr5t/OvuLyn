# OvuLyn - Product Requirements Document (PRD)

## 1. Overview
OvuLyn is a premium, AI-powered menstrual cycle and reproductive health tracking app for modern women. Moving beyond traditional "calendar counting," OvuLyn integrates Google Generative AI (Gemini) to act as an empathetic, medical-grade companion. It tracks physical symptoms, emotional states, and predictive cycles while offering real-time, personalized insights.

## 2. Target Audience
- Women aged 16-45 seeking a beautiful, private, and highly personalized cycle tracking experience.
- Users frustrated by clinical, unintuitive, or ad-riddled competitors.
- Tech-forward individuals who appreciate actionable AI insights (e.g., photo analysis of breakouts, voice journaling for moods).

## 3. Core Capabilities
### 3.1. Predictive Cycle Engine
- Logs period start/end dates, spotting, and flow intensity.
- Estimates ovulation and fertile windows.
- Adaptive algorithm that learns from historical variance.

### 3.2. Luna AI Companion
- **AI Voice & Text Journal:** Users log their daily mood and symptoms via natural language, which Luna parses into structured data.
- **AI Camera Analysis:** Analyzes photos for cycle-related skin changes (e.g., hormonal acne) and logs them automatically.
- **Conversational Insights:** Users can ask Luna specific questions about their health (e.g., "Why am I feeling so tired today?") and get context-aware answers.

### 3.3. Premium Tier (OvuPro)
- Partner Mode: Securely share cycle status with a partner.
- Export to Doctor: Generate professional PDF reports of health data.
- Deep AI Analytics: Extended history analysis, personalized supplement recommendations, and symptom correlation charts.

## 4. Competitive Advantage
- **Aesthetic First:** A premium, "glassmorphic" UI with a dynamic, changing theme based on the current cycle phase (Menstrual, Follicular, Ovulation, Luteal).
- **Privacy First:** Emphasizing secure data handling, discrete native widgets, and explicit consents for AI processing.
- **Effortless Logging:** Moving away from endless checkboxes to voice, image, and free-text AI parsing.

## 5. Security & Privacy Strategy
- Supabase Row Level Security (RLS) ensuring data is completely siloed.
- Explicit Opt-In required for AI processing of sensitive text/images.
- Soft-delete retention policies and automated scrubbing for deleted accounts.

## 6. Future Roadmap
- Phase 1 (Launch): Core tracking, AI journaling, basic Luna insights, macOS/iOS release.
- Phase 2: Partner Mode, OvuPro subscriptions, wearable integrations (HealthKit/Google Fit).
- Phase 3: Community features (moderated forums, shared journeys).
