# OvuLyn Visual Language & Motion Design System

This is the master design specification for OvuLyn. It dictates how the app must look, feel, and move.

## 🎨 Core Design Philosophy
The application must feel emotionally intelligent, premium, elegant, calming, and memorable. It should feel handcrafted by senior designers from Apple, Oura, Headspace, Arc Browser, Notion, Discord, and Airbnb.

**Visual Keywords:** Moonlight, Aurora, Lavender, Soft gradients, Organic shapes, Floating elements, Depth, Calm motion, Gentle transitions.

**Strict Anti-Patterns (NEVER USE):**
- Generic healthcare apps or hospital-like interfaces
- Standard Material Icons
- Emoji packs or stock illustrations
- Flat dashboard cards
- AI-generated looking interfaces
- Clipart or pink overload

---

## ✨ Motion & Depth (The 5-Layer Parallax System)
OvuLyn employs cinematic depth to create a living interface. The `DashboardScreen` and `StoryViewerScreen` use a 5-layer parallax engine.

- **Layer 1:** Animated gradient background (Infinite 20s loop) - Moves at **20% speed**
- **Layer 2:** Floating particles (Slow movement, random paths)
- **Layer 3:** Central objects (The Cycle Planet, illustrations) - Moves at **50% speed**
- **Layer 4:** Glassmorphism Cards & Content - Moves at **100% speed**
- **Layer 5:** Interactive Controls & Text - Moves at **85% speed**

*Phone Motion Effects:* When the user tilts the device, the background shifts slightly, particles move, and cards respond subtly to create elegant depth.

---

## 🌍 The OvuLyn Cycle Planet
We do not use standard progress rings or basic circles. The centerpiece of the Dashboard is the **Interactive Cycle Planet**. 
- It is a living, animated planet with 4 visible regions (Menstrual, Follicular, Ovulation, Luteal).
- It features cloud movement, particle effects, region glows, and phase transitions as the user progresses.

---

## 🎨 Custom Icon System
The app uses an entirely custom library of 120+ handcrafted icons.
- **Style:** Rounded geometry, consistent visual weight, soft corners, organic curves, subtle gradients, motion-ready.
- **States:** Every icon must support Idle, Hover, Pressed, and Animated states.

### Mood Collection (Replacing Emojis)
- **Happy (Moon Bloom):** Glowing moon flower opening. Petals slowly bloom.
- **Relaxed (Lavender Calm):** Lavender leaves floating with a gentle breathing motion.
- **Excited (Aurora Energy):** Aurora wave with an energy pulse.
- **Romantic (Sunset Glow):** Warm glowing horizon with a soft shimmer.
- **Sad (Gentle Rain):** Tiny rain cloud with slow falling droplets.
- **Stressed (Storm Cloud):** Small storm cloud with a subtle electric pulse.

### Symptom Icon System
- **Headache:** Head silhouette surrounded by soft aura rings (Slow pulse).
- **Fatigue:** Floating cloud with drifting particles (Slow downward movement).
- **Cramps:** Circular pulse waves (Breathing rhythm).
- **Acne:** Blooming skin flower (Gentle expansion).
- **Bloating:** Soft expanding sphere (Subtle inflate-deflate motion).
- **Nausea:** Flowing spiral (Slow rotation).
- **Back Pain:** Glowing spine arc (Pulse effect).

### Fertility & Pregnancy Icons
- **Ovulation:** Golden orb emerging from petals (Light burst).
- **Fertility Window:** Radiating circle (Expanding waves).
- **Conception:** Two orbiting particles (Smooth orbital motion).
- **Week Tracker:** Growing moon phases (Progressive transformation).
- **Baby Growth:** Seed becoming flower (Growth sequence).

---

## 📖 The Stories Experience
Stories combine the best of Apple Journal, Headspace, and Calm. They use the 5-layer parallax system described above.
- **Cycle Insight Story:** Moonlit sky (Layer 1) -> Floating flowers (Layer 2) -> Cycle Illustration (Layer 3) -> Drifting Particles (Animation).
- **Fertility Story:** Golden sunrise background -> Petal field mid-layer -> Educational cards foreground.
- **Pregnancy Story:** Cloudscape background -> Growing plant mid-layer -> Milestone information foreground.

---

## 💎 Premium Theme Previews
When a user taps a theme in the Theme Studio, they are shown a highly immersive, live mini-dashboard preview showcasing animated cards, custom icons, background effects, and the app icon preview.
- **Lavender Dreams:** Lavender petals, purple glow, lavender illustrations.
- **Winter Frost:** Snow particles, frost glass effects, ice crystal icons.
- **Cosmic Galaxy:** Star particles, nebula gradients, orbiting motion.

## 🚀 Animation Technology Stack
- Flutter (Native animations)
- Flutter Animate (For rapid UI entrances and states)
- Rive / Lottie (For complex icon states and the Cycle Planet)
