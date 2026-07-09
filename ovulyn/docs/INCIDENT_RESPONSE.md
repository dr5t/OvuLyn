# Incident Response Plan

## 1. Severity Levels
- **SEV-1 (Critical):** App is completely unusable for most users, major data loss, or active security breach.
- **SEV-2 (High):** Core feature broken (e.g., AI analysis failing, logging fails to save) but app is partially usable.
- **SEV-3 (Medium):** Non-critical bug affecting a small percentage of users (e.g., UI glitch, delayed notification).

## 2. Immediate Actions (SEV-1 & SEV-2)
1. **Acknowledge:** On-call engineer acknowledges the alert.
2. **Communicate:** Update the internal status channel and, if necessary, post a public status update (e.g., "We are currently experiencing issues with Luna AI...").
3. **Mitigate:** Apply feature kill switches if a specific service is failing to prevent cascading errors.
4. **Investigate:** Analyze Supabase logs, Firebase Crashlytics, and Gemini API error rates.

## 3. Specific Scenarios
### 3.1. Gemini API Outage
- **Symptom:** AI Journaling and Camera Analysis fail or time out.
- **Action:** Flip the `ai_insights_enabled` feature switch to false. The app will fall back to manual text input and hide AI features until the API stabilizes.

### 3.2. Supabase Database Corruption/Downtime
- **Symptom:** App fails to load data, auth tokens rejected.
- **Action:** 
  1. Halt all write operations by enabling Maintenance Mode via the admin portal.
  2. Engage Supabase support immediately.
  3. Prepare for Point-in-Time Recovery (PITR) using the latest daily backup if corruption is confirmed.

### 3.3. Security Breach / Data Leak
- **Symptom:** Unauthorized access detected, bulk data extraction.
- **Action:**
  1. Revoke all compromised API keys/service roles.
  2. Invalidate all active user sessions (force re-login).
  3. Patch the vulnerability.
  4. Notify affected users within 72 hours per GDPR regulations.

## 4. Post-Mortem
Within 48 hours of resolving a SEV-1 or SEV-2 incident, complete a Root Cause Analysis (RCA) document detailing:
- Timeline of events
- Root cause
- Resolution steps
- Preventive measures to ensure it does not happen again.
