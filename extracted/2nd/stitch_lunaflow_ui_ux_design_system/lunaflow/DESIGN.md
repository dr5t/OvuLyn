---
name: LunaFlow
colors:
  surface: '#fef7ff'
  surface-dim: '#dfd7e6'
  surface-bright: '#fef7ff'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f9f1ff'
  surface-container: '#f3ebfa'
  surface-container-high: '#ede5f4'
  surface-container-highest: '#e8dfee'
  on-surface: '#1d1a24'
  on-surface-variant: '#4a4455'
  inverse-surface: '#332f39'
  inverse-on-surface: '#f6eefc'
  outline: '#7b7487'
  outline-variant: '#ccc3d8'
  surface-tint: '#732ee4'
  primary: '#630ed4'
  on-primary: '#ffffff'
  primary-container: '#7c3aed'
  on-primary-container: '#ede0ff'
  inverse-primary: '#d2bbff'
  secondary: '#b4136d'
  on-secondary: '#ffffff'
  secondary-container: '#fd56a7'
  on-secondary-container: '#600037'
  tertiary: '#730bc1'
  on-tertiary: '#ffffff'
  tertiary-container: '#8d36db'
  on-tertiary-container: '#f2dfff'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#eaddff'
  primary-fixed-dim: '#d2bbff'
  on-primary-fixed: '#25005a'
  on-primary-fixed-variant: '#5a00c6'
  secondary-fixed: '#ffd9e4'
  secondary-fixed-dim: '#ffb0cd'
  on-secondary-fixed: '#3e0022'
  on-secondary-fixed-variant: '#8c0053'
  tertiary-fixed: '#f0dbff'
  tertiary-fixed-dim: '#ddb7ff'
  on-tertiary-fixed: '#2c0051'
  on-tertiary-fixed-variant: '#6900b3'
  background: '#fef7ff'
  on-background: '#1d1a24'
  surface-variant: '#e8dfee'
typography:
  display-lg:
    fontFamily: Manrope
    fontSize: 40px
    fontWeight: '700'
    lineHeight: 48px
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Manrope
    fontSize: 32px
    fontWeight: '600'
    lineHeight: 40px
    letterSpacing: -0.01em
  headline-lg-mobile:
    fontFamily: Manrope
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
  headline-md:
    fontFamily: Manrope
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
  title-lg:
    fontFamily: Inter
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 28px
  body-lg:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  body-md:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  label-md:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
    letterSpacing: 0.05em
  label-sm:
    fontFamily: Inter
    fontSize: 10px
    fontWeight: '600'
    lineHeight: 14px
    letterSpacing: 0.08em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 8px
  xs: 4px
  sm: 12px
  md: 16px
  lg: 24px
  xl: 32px
  xxl: 48px
  container-margin: 20px
  gutter: 16px
---

## Brand & Style
The design system is engineered for a premium menstrual health platform that balances medical-grade precision with an elegant, empathetic user experience. The brand personality is authoritative yet nurturing, moving away from stereotypical "pink" tracking apps toward a sophisticated healthcare aesthetic.

The visual style combines **Modern Corporate** reliability with subtle **Glassmorphism**. It utilizes generous white space, soft organic shapes, and a refined hierarchy to reduce cognitive load during sensitive health tracking. The interface should feel like a high-end wellness sanctuary—calm, private, and exceptionally organized.

## Colors
The palette is rooted in a "Clinical-Chic" philosophy. The **Primary Soft Purple** (#7C3AED) provides a sense of wisdom and stability, serving as the main touchpoint for navigation and primary actions. **Secondary Rose Pink** (#EC4899) is used sparingly for cycle-specific highlights and biological data points, while **Lavender** (#A855F7) acts as a soft accent for secondary information.

The background uses a slightly cool-toned off-white (#FAFAFC) to reduce eye strain. Semantic colors (Success, Warning, Danger) are desaturated slightly to maintain the premium feel while remaining clearly legible for health alerts.

## Typography
This design system uses a dual-font strategy to balance character with utility. **Manrope** is utilized for headlines and display text to provide a modern, balanced, and approachable personality. Its geometric nature feels organized and professional.

**Inter** is the workhorse for all body text, data entry, and labels. Its high x-height and exceptional legibility ensure that medical data and calendar details are easily readable at small sizes. All uppercase labels should have increased letter spacing to enhance scanability in dense data views.

## Layout & Spacing
The layout follows a **Fixed Grid** model for mobile (4 columns) and a **Fluid Grid** for larger screens (8 or 12 columns). Spacing is strictly based on an 8px rhythmic scale to maintain mathematical harmony.

Information density should remain low to moderate. Cards should have a minimum internal padding of 24px (`lg`) to create an airy, premium feel. For dashboard layouts, use "Safe Areas" of 20px on the horizontal edges to ensure content does not feel cramped on edge-to-edge mobile displays.

## Elevation & Depth
Depth is conveyed through **Glassmorphism** and **Tonal Layers** rather than heavy shadows. 

1.  **Base Layer:** The surface (#FAFAFC).
2.  **Mid Layer:** Cards use a pure white background with a very soft, 10% opacity primary-tinted shadow (Blur: 20px, Y: 4px).
3.  **Floating Layer:** Modals and navigation bars utilize a backdrop-filter (blur: 12px) with 80% opacity white fill and a thin 1px white border to simulate high-end frosted glass.
4.  **Interactive Elements:** Buttons use a slight inner glow rather than a drop shadow to appear "tactile" and soft.

## Shapes
In alignment with the "Soft Organic" aesthetic, the design system employs a generous corner radius. While the default `rounded-md` is 0.5rem (8px) for small components like inputs, the core container elements—such as dashboard cards and modals—must use a **20px (1.25rem)** radius to evoke a friendlier, less "boxy" medical feel. 

Buttons and chips should lean towards the **Pill-shaped** (rounded-full) category to reinforce the approachable nature of the brand.

## Components
-   **Buttons:** Primary buttons use a solid gradient from Primary (#7C3AED) to Accent (#A855F7). Secondary buttons use a "Ghost" style with a 1px Primary border.
-   **Cards:** Every card must have a 20px border radius. Use subtle gradients for background fills in data-heavy cards to distinguish between "Phase" types (e.g., Follicular vs. Luteal).
-   **Inputs:** Fields should be 48px or 56px in height with 12px roundedness. Active states are indicated by a 2px Primary border and a soft Primary-tinted outer glow.
-   **Chips/Tags:** Used for symptom logging. These should be pill-shaped with a light Lavender background and Primary text color.
-   **Data Visualizations:** Use "Soft Line" charts with area fills. Data points should be large, circular, and highly touchable.
-   **Navigation:** A glassmorphic bottom bar with blurred background, using icons with 2px stroke weights. Active icons should use the Secondary Rose Pink to highlight the current focus.