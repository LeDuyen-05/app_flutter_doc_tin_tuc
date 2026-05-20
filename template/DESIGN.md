---
name: The Design System
colors:
  surface: '#f9f9f9'
  surface-dim: '#dadada'
  surface-bright: '#f9f9f9'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f3f3f3'
  surface-container: '#eeeeee'
  surface-container-high: '#e8e8e8'
  surface-container-highest: '#e2e2e2'
  on-surface: '#1a1c1c'
  on-surface-variant: '#464653'
  inverse-surface: '#2f3131'
  inverse-on-surface: '#f1f1f1'
  outline: '#767684'
  outline-variant: '#c6c5d5'
  surface-tint: '#4b53bc'
  primary: '#00003c'
  on-primary: '#ffffff'
  primary-container: '#000080'
  on-primary-container: '#777eea'
  inverse-primary: '#bfc2ff'
  secondary: '#516169'
  on-secondary: '#ffffff'
  secondary-container: '#d2e2ec'
  on-secondary-container: '#55656d'
  tertiary: '#050c12'
  on-tertiary: '#ffffff'
  tertiary-container: '#1a232a'
  on-tertiary-container: '#818a93'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#e0e0ff'
  primary-fixed-dim: '#bfc2ff'
  on-primary-fixed: '#00006e'
  on-primary-fixed-variant: '#3239a3'
  secondary-fixed: '#d5e5ef'
  secondary-fixed-dim: '#b9c9d3'
  on-secondary-fixed: '#0e1d25'
  on-secondary-fixed-variant: '#3a4951'
  tertiary-fixed: '#dbe4ed'
  tertiary-fixed-dim: '#bfc8d0'
  on-tertiary-fixed: '#141d23'
  on-tertiary-fixed-variant: '#3f484f'
  background: '#f9f9f9'
  on-background: '#1a1c1c'
  surface-variant: '#e2e2e2'
typography:
  display-lg:
    fontFamily: Work Sans
    fontSize: 34px
    fontWeight: '700'
    lineHeight: 42px
    letterSpacing: -0.02em
  headline-md:
    fontFamily: Work Sans
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
    letterSpacing: -0.01em
  headline-sm:
    fontFamily: Work Sans
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 28px
  body-reading:
    fontFamily: Work Sans
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 30px
  body-ui:
    fontFamily: Work Sans
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  label-sm:
    fontFamily: Work Sans
    fontSize: 13px
    fontWeight: '500'
    lineHeight: 16px
    letterSpacing: 0.02em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 4px
  xs: 8px
  sm: 12px
  md: 16px
  lg: 24px
  xl: 40px
  margin-mobile: 20px
  gutter-mobile: 16px
---

## Brand & Style

This design system is built on the principles of **Minimalism** and **Modern Editorial** design. The personality is intellectual, calm, and unobtrusive, positioning the content as the sole hero of the experience. It targets a sophisticated audience that values clarity and focus over visual noise.

The emotional response is one of "digital quietude"—an environment where the user feels they can settle into long-form content without distraction. By utilizing heavy whitespace and a restricted color palette, the UI disappears to facilitate deep work and comprehension. The style is strictly functional, utilizing structural alignment and typographic hierarchy rather than decorative elements to guide the user.

## Colors

The color strategy for the design system prioritizes high-contrast legibility and a sense of authority. 

- **Primary:** A deep navy blue (#000080) is reserved exclusively for primary actions, active navigation states, and key interactive highlights.
- **Surface & Background:** The application background is a pure #FFFFFF to maximize the "paper" feel. A subtle light gray (#F5F5F5) is used for secondary surfaces like cards and section dividers to provide a soft distinction without introducing visual weight.
- **Typography:** The primary text color is a dark slate (#2F3E46). This is purposefully softer than pure black to reduce eye strain during prolonged reading sessions while maintaining a high WCAG contrast ratio.

## Typography

The design system utilizes **Work Sans** across all levels to maintain a professional and grounded aesthetic. The typographic scale is specifically tuned for readability. 

The `body-reading` level features an increased line height (1.6x) and a slightly larger font size to optimize the mobile screen for long-form consumption. Headlines utilize tighter tracking and heavier weights to provide clear structural anchors within articles. Label styles are set in a medium weight with slight tracking for immediate scanning of metadata (e.g., timestamps, author names).

## Layout & Spacing

The layout philosophy follows a **fixed-margin fluid grid** model. On mobile, a standard 4-column grid is used, but the system relies primarily on a generous 20px outer margin to create a "frame" for the content.

The spacing rhythm is built on a 4px baseline, but defaults to larger increments (16px and 24px) to enforce the minimalist aesthetic. Significant vertical white space (40px) is mandated between major content sections to prevent the UI from feeling cramped and to signal transitions in the narrative flow.

## Elevation & Depth

To maintain the minimalist aesthetic, the design system avoids heavy shadows. Depth is communicated through **low-contrast outlines** and **tonal layers**.

- **Level 0 (Base):** Pure #FFFFFF background.
- **Level 1 (Cards/Sections):** #F5F5F5 surface with no border, or #FFFFFF surface with a 1px #F5F5F5 border.
- **Level 2 (Interactive/Floating):** A very soft, highly diffused ambient shadow (0px 4px 20px, 4% opacity) is permitted only for floating action buttons or top-level navigation bars to subtly lift them from the scrollable content.

There are no heavy gradients or harsh shadows allowed.

## Shapes

The design system uses a **Rounded** shape language to soften the clinical feel of a minimalist layout. 

Standard components like input fields and small cards use a 0.5rem (8px) radius. Larger container elements and hero images utilize 1rem (16px) or 1.5rem (24px) to create a modern, approachable feel. This consistent rounding creates a visual rhythm that balances the sharp, professional nature of the typography.

## Components

- **Buttons:** Primary buttons are solid Navy (#000080) with white text, utilizing a 0.5rem corner radius. Secondary buttons use a #F5F5F5 background with Slate text.
- **Cards:** Content cards should be flat, using either a light gray background or a simple 1px border. Padding inside cards must be generous (20px or more) to ensure text does not feel crowded.
- **Chips:** Used for categories and tags. These should be pill-shaped with a light gray fill and no border. When active, they transition to the primary Navy color.
- **Input Fields:** Minimalist design with a 1px #F5F5F5 border. On focus, the border transitions to Navy. Labels are always visible above the field in the `label-sm` style.
- **Lists:** Clean rows separated by a 1px light gray line. Tapping states should be indicated by a subtle shift to #F5F5F5.
- **Reading Progress Bar:** A thin, 2px Navy bar at the top of the viewport that fills as the user scrolls through an article, providing non-intrusive feedback.