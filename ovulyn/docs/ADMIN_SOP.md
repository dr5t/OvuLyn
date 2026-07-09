# Super Admin Standard Operating Procedures (SOP)

## 1. Feature Kill Switches
In the event of a critical service failure (e.g., Gemini API outage, Supabase latency), Super Admins can disable specific features globally without deploying new code.
- **Location:** Supabase `app_config` table.
- **Process:** Update the `is_enabled` boolean for the corresponding feature flag (e.g., `ai_insights_enabled = false`). The app polls this config on startup and hides the affected UI components gracefully.

## 2. Moderation Queue
If community features are launched, all reported content flows into the Admin Dashboard.
- **Triage Priority:** Hate speech > Harassment > Spam.
- **Actions:** 
  - Dismiss Report
  - Delete Content
  - Suspend User (Temporary 7 days or Permanent)

## 3. Abuse Detection & Rate Limiting
Automated flags monitor for anomalous behavior:
- > 100 API requests per hour (potential AI scraping).
- Mass account creation from a single IP.
- **Response:** Automated temporary shadowban. Super Admins must manually review and lift the ban if determined to be a false positive.

## 4. User Data Requests (GDPR/CCPA)
- **Data Export:** Users can request a dump of their data. Super Admins should generate the JSON payload via the internal admin tool and deliver securely within 14 days.
- **Right to be Forgotten:** If a user requests immediate hard deletion, Super Admins can execute the purge script manually, bypassing the 30-day soft delete window.
