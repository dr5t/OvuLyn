# API & Integrations - OvuLyn

## 1. Supabase (Backend-as-a-Service)
- **Role:** Primary database, authentication provider, and edge function host.
- **SDK:** `supabase_flutter`
- **Key Environments:** 
  - Staging: `https://<staging-ref>.supabase.co`
  - Production: `https://<prod-ref>.supabase.co`
- **Usage:** Used extensively across the app for data persistence and real-time syncing.

## 2. Google Generative AI (Gemini)
- **Role:** Powers the Luna AI Companion for conversational health insights, symptom parsing from free-form text, and skin analysis from camera uploads.
- **SDK:** `google_generative_ai`
- **Models Used:** 
  - `gemini-1.5-flash`: For fast text generation and classification.
  - `gemini-1.5-pro`: For multimodal analysis (images).
- **Authentication:** Currently requires a direct API key (to be migrated to backend proxy/edge function for security in production).

## 3. Firebase Cloud Messaging (FCM) / Local Notifications
- **Role:** Sending push notifications and predictive alerts.
- **SDK:** `firebase_messaging`, `flutter_local_notifications`
- **Usage:** Delivers reminders for logging, period onset predictions, and ovulation window alerts.

## 4. Future Integrations (Roadmap)
- **RevenueCat:** For managing in-app purchases and OvuPro subscriptions across iOS and Android.
- **Apple HealthKit / Google Fit:** For reading basal body temperature, heart rate variability, and sleep data to feed into the prediction engine.
