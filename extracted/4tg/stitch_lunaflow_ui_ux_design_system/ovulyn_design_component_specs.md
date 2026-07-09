# Ovulyn Design System & Components

This document outlines the visual language and shared components for **Ovulyn**, a premium menstrual health tracking application.

## 1. Visual Foundation

### Color Palette
- **Primary:** `#7C3AED` (Soft Purple) - Used for primary actions, active states, and brand presence.
- **Secondary:** `#EC4899` (Rose Pink) - Used for period tracking and feminine accents.
- **Accent:** `#A855F7` (Lavender) - Used for fertile window and secondary highlights.
- **Success:** `#10B981` (Emerald) - Used for positive health scores and "stable" trends.
- **Warning:** `#F59E0B` (Amber) - Used for reminders or caution.
- **Surface:** `#FEF7FF` - A soft, off-white purple tint for backgrounds to reduce eye strain.

### Typography (Manrope)
- **Headline (Large):** 32px/40px, Bold. Used for welcome screens and key metrics.
- **Headline (Medium):** 24px/32px, Semi-Bold. Used for section titles.
- **Body (Large):** 16px/24px, Regular. Used for primary descriptions and chat bubbles.
- **Label (Medium):** 12px/16px, Medium. Used for navigation and small captions.

### Shape & Elevation
- **Corner Radius:** 16px - 24px for a soft, modern feel.
- **Shadows:** Soft, diffused shadows with a tint of the primary color (`rgba(124, 58, 237, 0.1)`).
- **Glassmorphism:** Subtile `backdrop-blur-xl` used on navigation bars and overlays.

---

## 2. Core Components

### Top Navigation Bar
- **Leading:** User Profile Avatar.
- **Title:** Centered brand name "Ovulyn" or page title.
- **Trailing:** Notification icon with badge.
- **Style:** Fixed top, blur background, subtle bottom border.

### Bottom Navigation Bar
- **Tabs:** Home, Calendar, Insights, AI Assistant, Profile.
- **Interaction:** Active state uses the secondary Rose Pink; inactive uses a muted variant.
- **Style:** Fixed bottom, rounded top corners (12px), elevated shadow.

### Circular Cycle Indicator
- **Visual:** A large, gradient-stroked circle representing the full cycle.
- **Center:** Displays "Day X", "Current Phase", and "Countdown to Period".
- **Interaction:** Animated progress based on current cycle day.

### Health Cards
- **Structure:** White background, 20px padding, 24px radius.
- **Content:** Icon (top-left/right), Title, Metric, and Trend indicator.
- **Usage:** Used for cycle length, period duration, and symptom trends.

### AI Assistant Interface
- **Bubbles:** "You" bubbles are solid Primary Purple; "Ovulyn AI" bubbles are light Lavender.
- **Quick Actions:** Pill-shaped chips for "Symptom analysis", "Cycle insights", etc.

---

## 3. Design Principles
- **Clarity:** Medical information is presented with clear hierarchy and no clutter.
- **Trust:** Use of professional typography and consistent spacing (8px grid).
- **Empathy:** Soft colors and rounded shapes provide a supportive, non-clinical atmosphere.
