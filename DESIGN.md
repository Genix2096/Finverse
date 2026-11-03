---
name: FinVerse
description: Learn Finance. Build Wealth. Make Better Decisions.
colors:
  primary: "#FF6B35"
  primary-dark: "#E55A24"
  primary-light: "#FF8C5A"
  canvas: "#0A0A0A"
  surface-1: "#111111"
  surface-2: "#1A1A1A"
  surface-3: "#222222"
  card-glass: "rgba(255, 255, 255, 0.03)"
  border-hairline: "rgba(255, 255, 255, 0.08)"
  border-strong: "rgba(255, 255, 255, 0.15)"
  text-primary: "#FAFAFA"
  text-muted: "#A1A1AA"
  accent-cyan: "#06b6d4"
  accent-emerald: "#34d399"
  accent-blue: "#3B82F6"
typography:
  display:
    fontFamily: "Inter, system-ui, sans-serif"
    fontSize: "3.5rem"
    fontWeight: 800
    lineHeight: 1.1
    letterSpacing: "-0.02em"
  headline:
    fontFamily: "Inter, system-ui, sans-serif"
    fontSize: "2.25rem"
    fontWeight: 700
    lineHeight: 1.2
    letterSpacing: "-0.02em"
  title:
    fontFamily: "Inter, system-ui, sans-serif"
    fontSize: "1.25rem"
    fontWeight: 600
    lineHeight: 1.4
    letterSpacing: "-0.01em"
  body:
    fontFamily: "Inter, system-ui, sans-serif"
    fontSize: "1rem"
    fontWeight: 400
    lineHeight: 1.6
    letterSpacing: "0em"
  label:
    fontFamily: "JetBrains Mono, Fira Code, monospace"
    fontSize: "0.75rem"
    fontWeight: 500
    lineHeight: 1.2
    letterSpacing: "0.02em"
rounded:
  sm: "6px"
  md: "10px"
  lg: "16px"
  xl: "20px"
  "2xl": "28px"
  full: "9999px"
spacing:
  xs: "4px"
  sm: "8px"
  md: "16px"
  lg: "24px"
  xl: "32px"
  "2xl": "48px"
components:
  button-primary:
    backgroundColor: "{colors.primary}"
    textColor: "#ffffff"
    rounded: "{rounded.lg}"
    padding: "10px 20px"
  button-primary-hover:
    backgroundColor: "{colors.primary-dark}"
  button-secondary:
    backgroundColor: "{colors.card-glass}"
    textColor: "{colors.text-primary}"
    rounded: "{rounded.lg}"
    padding: "10px 20px"
  card-glass:
    backgroundColor: "{colors.card-glass}"
    textColor: "{colors.text-primary}"
    rounded: "{rounded.xl}"
    padding: "24px 24px"
---

# Design System: FinVerse

## Overview

**Creative North Star: "The Obsidian Wealth Observatory"**

FinVerse is an institutional, analytical, and data-dense financial cockpit where complex monetary mechanics glow with luminous amber clarity against a disciplined pitch canvas. Rather than relying on cold corporate banking conventions or chaotic toy-like gamification, the interface conveys quiet authority, precision, and empowerment. It treats personal finance not as an abstract burden, but as an observable, governable instrument panel.

The visual experience balances dark glassmorphic depth with strict information density. Surfaces sit in disciplined tonal layers of obsidian and smoke, illuminated by fine 1px luminous hairline borders and focused radiant ember accents. Visual noise is aggressively eliminated so that calculations, milestone roadmaps, and educational concepts take center stage with high scannability and speed.

**Key Characteristics:**
- **Disciplined Dark Cockpit:** Deep `#0A0A0A` obsidian ground with tonal `#111111` surfaces and low-opacity smoked glass panels.
- **Radiant Ember Energy:** Purposeful `#FF6B35` accent used deliberately to highlight key actions, milestones, and active states without visual saturation.
- **Precision Data Typography:** High-contrast `Inter` headlines with negative tracking paired with monospaced `JetBrains Mono` for calculations and metrics.
- **Tactile Feedback:** Responsive micro-scaling (`scale-[1.02]`), gentle 1px border glows, and distinct focus ring feedback.

## Colors

The palette balances pitch obsidian neutrals with a vivid, high-energy ember accent and analytical secondary indicators.

### Primary
- **Radiant Ember** (`#FF6B35`): Primary call-to-action buttons, key milestones, active navigation states, and focal glows. Used deliberately to guide intent.
- **Ember Dark** (`#E55A24`): Primary button hover state and active pressed interaction.
- **Ember Light** (`#FF8C5A`): Gradient highlights, accent borders, and micro-badges.

### Secondary
- **Terminal Cyan** (`#06B6D4`): Informational chips, secondary auth button gradient accents, and tech tags.
- **Emerald Growth** (`#34D399` / `#10B981`): Success indicators, positive returns, completed roadmap steps, and calculator yields.
- **Market Blue** (`#3B82F6`): Guided roadmap paths, external links, and neutral reference tags.

### Neutral
- **Obsidian Pitch** (`#0A0A0A`): Base background canvas for all viewport layouts.
- **Surface Layer 1** (`#111111`): Base card background, sidebar surface, and header backdrops.
- **Surface Layer 2** (`#1A1A1A`): Elevated containers, nested interactive areas, and dropdown panels.
- **Surface Layer 3** (`#222222`): Form input fills, hover rows, and separator chips.
- **Smoked Glass** (`rgba(255, 255, 255, 0.03)`): Translucent card body with backdrop blur.
- **Hairline Border** (`rgba(255, 255, 255, 0.08)`): Standard structural division and card boundaries.
- **Strong Border** (`rgba(255, 255, 255, 0.15)`): Elevated container borders and active element perimeters.
- **Lunar Bone** (`#FAFAFA`): High-contrast primary headings, card titles, and emphasized values.
- **Muted Slate** (`#A1A1AA`): Secondary descriptions, explanatory subtitles, and inactive labels.

### Named Rules
**The Rarity of Fire Rule.** The Radiant Ember accent (`#FF6B35`) must occupy less than 10% of any given viewport. Its power comes from contrast against the obsidian ground; saturation dilutes urgency and visual hierarchy.

## Typography

**Display Font:** `Inter` (sans-serif, system fallback)
**Body Font:** `Inter` (sans-serif, system fallback)
**Label/Mono Font:** `JetBrains Mono` (monospace, Fira Code fallback)

**Character:** A pairing of surgical clarity and technical authority. `Inter` delivers neutral, legible copy at all scales with tight tracking for confident headlines, while `JetBrains Mono` handles formulas, inputs, and currencies with terminal precision.

### Hierarchy
- **Display** (800, `3.5rem` / `clamp(2.5rem, 5vw, 4rem)`, `line-height: 1.1`, `letter-spacing: -0.02em`): Hero landing page assertions and major section openings.
- **Headline** (700, `2.25rem`, `line-height: 1.2`, `letter-spacing: -0.02em`): Dashboard view headers, module titles, and calculator hero metrics.
- **Title** (600, `1.25rem`, `line-height: 1.4`, `letter-spacing: -0.01em`): Card headers, tool section labels, and roadmap milestone nodes.
- **Body** (400, `1rem`, `line-height: 1.6`, `letter-spacing: 0em`): Explanatory financial paragraphs and lesson text. Max line length constrained to 65–75ch.
- **Label** (500, `0.75rem`, `line-height: 1.2`, `letter-spacing: 0.02em`, uppercase): Table column headers, currency indicators, status tags, and metadata timestamps.

### Named Rules
**The Mono-for-Money Rule.** Every numeric financial metric, interest rate, percentage yield, and currency value must be rendered with tabular figures or `JetBrains Mono` to prevent column drift and ensure scannable alignment.

## Layout

- **Container Model:** Centered container grid with fixed max-widths:
  - `sm`: `max-w-3xl` (read views, single-column articles, auth layouts)
  - `md`: `max-w-5xl` (calculators, quizzes)
  - `lg`: `max-w-6xl` (curriculum modules, roadmaps)
  - `xl`: `max-w-7xl` (dashboard views, landing pages)
- **Grid & Spacing:** 8-point spatial model. Gaps scale strictly via `4px`, `8px`, `16px`, `24px`, `32px`, `48px`, and `64px`.
- **Responsive Padding:** `px-4` on mobile viewports scaling up to `px-6` and `px-8` on desktop breakpoints (`640px`, `1024px`, `1280px`).
- **Density:** High information density. Cards pack essential controls and indicators compactly without feeling cramped, avoiding excessive empty white/black space.

## Elevation & Depth

FinVerse avoids heavy drop shadows, relying instead on **deep tonal glassmorphism** and ambient glow lighting. Depth is created through layering luminous translucency over deep surfaces:

### Shadow Vocabulary
- **Card Ambient** (`box-shadow: 0 0 0 1px rgba(255,255,255,0.06), 0 4px 24px rgba(0,0,0,0.4)`): Rest elevation for default cards, creating subtle perimeter lift.
- **Elevated Panel** (`box-shadow: 0 0 0 1px rgba(255,255,255,0.08), 0 8px 40px rgba(0,0,0,0.6)`): Flyouts, modal dialogs, and sticky toolbars.
- **Ember Glow** (`box-shadow: 0 0 20px rgba(255,107,53,0.3)`): Active CTA hover state, glowing focused indicators, and key achievement highlights.
- **Hover Lift** (`box-shadow: 0 0 0 1px rgba(255,107,53,0.2), 0 12px 40px rgba(0,0,0,0.5)`): Interactive card hover state accompanied by `-translate-y-1`.

### Named Rules
**The Tonal Layering Rule.** Depth is communicated through brightness and border luminosity rather than blur spread. Deeper background layers are darker (`#0A0A0A`); interactive foreground surfaces are brighter (`#1A1A1A` / glass) with 1px border definition.

## Shapes

- **Border Radius Strategy:**
  - `sm` (`6px`): Input icons, mini tooltips, and badges.
  - `md` (`10px`): Form inputs, standard badges, and nested sub-panels.
  - `lg` (`16px`): Buttons, pill buttons, and compact tool cards.
  - `xl` (`20px`): Main interface cards, dashboard widgets, and modal frames.
  - `2xl` (`28px`): Hero cards and prominent showcase callouts.
  - `full` (`9999px`): Status pills, avatar frames, and circular icon wrappers.
- **Borders & Framing:** 1px hairline translucent borders (`rgba(255,255,255,0.08)`) encase every container, giving each surface a defined silhouette against the dark background.

## Components

### Buttons
- **Shape:** Rounded-xl (`rounded-xl` / `16px`), font-weight 600.
- **Primary:** Background `#FF6B35`, text `#FFFFFF`, padding `h-10 px-5` (medium) or `h-12 px-7` (large). Transitions `scale-[1.02]` on hover and `scale-[0.98]` on active press with amber shadow glow.
- **Secondary:** Background `rgba(255, 255, 255, 0.06)`, border `rgba(255, 255, 255, 0.1)`, text `#FFFFFF`.
- **Outline:** 1px solid `#FF6B35`, text `#FF6B35`, hover background `rgba(255,107,53,0.08)`.
- **Ghost:** Transparent background, text `#A1A1AA`, hover text `#FFFFFF` with `rgba(255,255,255,0.06)` fill.

### Cards / Containers
- **Corner Style:** `rounded-2xl` (`20px`).
- **Background:** `rgba(255, 255, 255, 0.03)` with `backdrop-filter: blur(12px)`.
- **Border:** 1px solid `rgba(255, 255, 255, 0.08)`.
- **Padding:** Default `p-6` (`24px`).
- **Hover State:** Optional `hover:-translate-y-1` and subtle border tint `rgba(255, 107, 53, 0.2)`.

### Badges & Chips
- **Corner Style:** `rounded-full` (`9999px`), padding `px-3 py-1 text-xs`, font-weight 600.
- **Variants:** Primary (`#FF6B35`), Success (`#10B981`), Warning (`#F59E0B`), Info (`#3B82F6`), Purple (`#8B5CF6`).
- **Treatment:** Low-opacity tinted background (`12%`) paired with 20% border and high-vibrancy text color.

### Form Inputs & Fields
- **Corner Style:** `rounded-md` (`10px`).
- **Background:** `rgba(255, 255, 255, 0.04)`.
- **Border:** 1px solid `rgba(255, 255, 255, 0.1)`.
- **Focus Treatment:** 2px ring with `rgba(255, 107, 53, 0.5)` outline and glowing glow offset.

### Navigation
- **Header:** Sticky top navbar with glassmorphic backdrop (`backdrop-filter: blur(16px)`), 1px bottom border `rgba(255,255,255,0.08)`.
- **Links:** Muted slate `#A1A1AA` transitioning to white `#FFFFFF` on hover, with a subtle ember indicator dot or underline for the active route.

## Do's and Don'ts

### Do:
- **Do** format all financial figures, calculations, and rates with monospaced tabular numerals (`font-mono`).
- **Do** maintain high visual contrast (WCAG AA minimum) for all text on dark surfaces (`#FAFAFA` for titles, `#A1A1AA` for descriptions).
- **Do** frame cards and modular widgets with 1px translucent borders (`rgba(255,255,255,0.08)`) to preserve clean separation.
- **Do** apply micro-interactions (`scale-[1.02]` on hover, `scale-[0.98]` on active press) to give interactive elements tactile feedback.
- **Do** restrict Radiant Ember (`#FF6B35`) to intentional calls-to-action, primary milestones, and focus rings.

### Don't:
- **Don't** introduce chaotic neon rainbows, animated gradient borders, or excessive pulsing effects that degrade the analytical cockpit feel.
- **Don't** use generic corporate banking blues or flat enterprise data-grid spreadsheets with harsh opaque white borders.
- **Don't** use low-contrast grey-on-dark-grey text that creates readability fatigue in dark mode.
- **Don't** use juvenile cartoon avatars, comic-style badges, or noisy gamification graphics.
- **Don't** make cards opaque grey without the glassmorphic backdrop-blur and 1px hairline stroke.
