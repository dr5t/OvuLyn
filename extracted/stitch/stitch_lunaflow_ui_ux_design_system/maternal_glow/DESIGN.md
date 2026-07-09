---
name: Maternal Glow
colors:
  surface: '#fff8f6'
  surface-dim: '#edd5cb'
  surface-bright: '#fff8f6'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#fff1eb'
  surface-container: '#ffeae0'
  surface-container-high: '#fce3d9'
  surface-container-highest: '#f6ded3'
  on-surface: '#251913'
  on-surface-variant: '#584237'
  inverse-surface: '#3c2d26'
  inverse-on-surface: '#ffede6'
  outline: '#8c7164'
  outline-variant: '#e0c0b1'
  surface-tint: '#FFF4ED'
  primary: '#9d4300'
  on-primary: '#ffffff'
  primary-container: '#f97316'
  on-primary-container: '#582200'
  inverse-primary: '#ffb690'
  secondary: '#944a00'
  on-secondary: '#ffffff'
  secondary-container: '#fd933d'
  on-secondary-container: '#693300'
  tertiary: '#006398'
  on-tertiary: '#ffffff'
  tertiary-container: '#00a2f4'
  on-tertiary-container: '#003554'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#ffdbca'
  primary-fixed-dim: '#ffb690'
  on-primary-fixed: '#341100'
  on-primary-fixed-variant: '#783200'
  secondary-fixed: '#ffdcc5'
  secondary-fixed-dim: '#ffb783'
  on-secondary-fixed: '#301400'
  on-secondary-fixed-variant: '#713700'
  tertiary-fixed: '#cde5ff'
  tertiary-fixed-dim: '#93ccff'
  on-tertiary-fixed: '#001d32'
  on-tertiary-fixed-variant: '#004b74'
  background: '#fff8f6'
  on-background: '#251913'
  surface-variant: '#f6ded3'
  success-emerald: '#10B981'
  shadow-tint: rgba(249, 115, 22, 0.08)
typography:
  headline-lg:
    fontFamily: Manrope
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 40px
    letterSpacing: -0.02em
  headline-lg-mobile:
    fontFamily: Manrope
    fontSize: 28px
    fontWeight: '700'
    lineHeight: 36px
    letterSpacing: -0.02em
  headline-md:
    fontFamily: Manrope
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
    letterSpacing: -0.01em
  body-lg:
    fontFamily: Manrope
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  body-md:
    fontFamily: Manrope
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  label-md:
    fontFamily: Manrope
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
    letterSpacing: 0.02em
  label-sm:
    fontFamily: Manrope
    fontSize: 10px
    fontWeight: '600'
    lineHeight: 12px
    letterSpacing: 0.05em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 8px
  card-padding: 20px
  container-margin: 24px
  gutter: 16px
---

## Brand & Style

This design system introduces a specialized "Pregnancy Mode" that pivots from menstrual health to maternal wellness. The brand personality is **nurturing, radiant, and precise**, evoking the warmth of a sunrise and the protective nature of motherhood. It maintains a "medical-grade" undercurrent to ensure users feel the data is reliable and safe, while the visual shell remains soft and approachable.

The design style is a blend of **Modern Soft UI** and **Glassmorphism**. It utilizes heavy background blurs, deep corner radii, and tonal layering to create an interface that feels like a premium digital sanctuary. The goal is to move away from the "urgency" of cycle tracking toward the "growth" of pregnancy, providing a calm, supportive environment for expecting parents.

## Colors

The color palette shifts to a warm, sun-kissed spectrum. The **Primary Warm Orange** symbolizes vitality and the metabolic heat of growth, while the **Light Peach** provides a softer secondary accent for secondary tracking metrics.

The **Surface** color is a critical departure from pure white; it is a very soft, warm off-white that reduces eye strain and feels more organic. Success states use a vibrant **Emerald**, which offers a natural, healthy contrast to the warm primary tones, used specifically for positive milestones and healthy development markers. Shadows are never neutral grey; they are always tinted with the primary orange to maintain the "glow" of the interface.

## Typography

This design system exclusively uses **Manrope** to maintain a modern, geometric, yet friendly character. The typography is structured to emphasize clarity and hierarchy, particularly for tracking fetal development and health metrics. 

Headlines use tighter letter-spacing and heavier weights to feel "grounded" and authoritative. Body text is optimized for readability with generous line heights, ensuring that long-form educational content regarding pregnancy is easy to digest. Labels are used sparingly for navigation and metadata, often employing a medium weight to ensure legibility against tinted backgrounds.

## Layout & Spacing

The layout follows a **Fixed Grid** philosophy on desktop/tablet and a **Fluid Content** model on mobile. A strict **8px base grid rhythm** governs all spatial relationships.

Content is housed within "Health Cards" that feature a standard 20px internal padding. On mobile devices, side margins are set to 24px to give the content "room to breathe," enhancing the premium, airy feel. The vertical rhythm relies on 8px increments (8, 16, 24, 32) to separate sections, creating a clear, predictable hierarchy of information.

## Elevation & Depth

Visual hierarchy is achieved through a combination of **Tonal Layers** and **Ambient Shadows**. 

1.  **Level 0 (Base):** The Surface color (#FFFBF7) acts as the foundation.
2.  **Level 1 (Cards):** Health cards and primary containers are pure white (#FFFFFF), lifted from the surface by a soft, diffused shadow tinted with the primary color (`rgba(249, 115, 22, 0.08)`).
3.  **Level 2 (Overlays/Navigation):** Navigation bars and modal overlays utilize **Glassmorphism**, with a high-intensity backdrop blur (xl) and a subtle 1px translucent border. This ensures that the content feels layered and integrated rather than flat and clinical.

## Shapes

The shape language is defined by significant **roundedness**, reinforcing the "maternal and nurturing" theme. Sharp corners are avoided entirely to minimize visual tension.

-   **Health Cards:** Use a 24px corner radius to create a soft, protective appearance.
-   **Standard Components:** Buttons and input fields use a 16px radius.
-   **Interactive Accents:** Pill-shaped (fully rounded) geometry is used for status chips and active navigation indicators to provide a clear contrast to the squarer cards.

## Components

### Buttons
Primary buttons are high-contrast, using the Primary Warm Orange with white text. They should have a subtle 4px vertical offset shadow to feel "pressable." Secondary buttons use a light peach tint with orange text.

### Health Cards
The centerpiece of the UI. These must have a white background, 24px corner radius, and 20px padding. They contain "Trend Indicators" (small sparklines or percentage chips) using the Success Emerald or Primary Orange.

### Circular Growth Indicator
A hero component for the dashboard that replaces the cycle tracker. It features a gradient-stroked circle (Primary to Light Peach) indicating the current week of pregnancy, with the "Baby Size" illustration or text in the center.

### Input Fields
Inputs should have a subtle #FFF4ED (Surface Tint) background and a 16px corner radius. The focus state uses a 2px Primary Orange border with a soft outer glow.

### Navigation Bars
Top and Bottom navigation must use `backdrop-blur-xl`. The Bottom Nav uses a 12px top-corner radius and pill-shaped active indicators for the current tab.

### Chips & Badges
Small, pill-shaped elements used for milestones (e.g., "Trimester 1"). These use low-opacity versions of the Primary or Success colors to keep the UI light.