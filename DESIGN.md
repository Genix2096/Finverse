---
name: FinVerse
description: Learn Finance. Build Wealth. Make Better Decisions.
theme: Remix A
colors:
  light:
    sidebar: "#E4EFEB"
    sidebar-active: "#FFFFFF"
    sidebar-text: "#081C2D"
    sidebar-muted: "#4F5D61"
    page: "#F5F7FA"
    card: "#FFFFFF"
    border: "#DDE2E6"
    text: "#081C2D"
    text-muted: "#5E6970"
    primary: "#1F7A63"
    primary-hover: "#186250"
    on-primary: "#FFFFFF"
    primary-tint: "#E3F1EC"
    on-primary-tint: "#165A49"
    reward: "#FC5B08"
    reward-tint: "#FFE8DC"
    on-reward-tint: "#B33F00"
    gain: "#15803D"
    loss: "#C0392B"
  dark:
    sidebar: "#06141F"
    sidebar-active: "#12324A"
    sidebar-text: "#E8EEF2"
    sidebar-muted: "#9AA3A8"
    page: "#081C2D"
    card: "#0F2638"
    border: "#1D3A52"
    text: "#F5F7FA"
    text-muted: "#9AA3A8"
    primary: "#3FB58F"
    primary-hover: "#5CC7A2"
    on-primary: "#04140E"
    primary-tint: "#12302A"
    on-primary-tint: "#8FD6BD"
    reward: "#FC6A1F"
    reward-tint: "#3A2216"
    on-reward-tint: "#FFB58C"
    gain: "#6FCF97"
    loss: "#E88C7D"
typography:
  heading: "Outfit"
  body: "Figtree"
  numbers: "DM Mono"
rounded:
  sm: "6px"
  md: "8px"
  lg: "10px"
  xl: "12px"
  "2xl": "14px"
---

# Design system: FinVerse (Remix A)

FinVerse is a calm place to learn about money. A soft emerald sidebar (navy in
dark mode) frames the page,
content sits on plain cards, emerald shows what to do next, and orange appears
only when the learner has earned something.

The values live in `frontend/app/globals.css`. Use the token classes in
components (`bg-card`, `text-muted-foreground`), never hex codes.

## Colours

| Role | Class | Light | Dark |
| --- | --- | --- | --- |
| Sidebar | `bg-sidebar` | `#E4EFEB` | `#06141F` |
| Sidebar, active item | `bg-sidebar-accent` | `#FFFFFF` | `#12324A` |
| Sidebar text | `text-sidebar-foreground` | `#081C2D` | `#E8EEF2` |
| Sidebar text, quiet | `text-sidebar-muted` | `#4F5D61` | `#9AA3A8` |
| Page | `bg-background` | `#F5F7FA` | `#081C2D` |
| Card | `bg-card` | `#FFFFFF` | `#0F2638` |
| Quiet fill (hover, chips) | `bg-secondary` | `#EDF1F4` | `#163147` |
| Border | `border-border` | `#DDE2E6` | `#1D3A52` |
| Text | `text-foreground` | `#081C2D` | `#F5F7FA` |
| Text, quiet | `text-muted-foreground` | `#5E6970` | `#9AA3A8` |
| Primary (emerald) | `bg-primary` | `#1F7A63` | `#3FB58F` |
| Primary, hover | `bg-primary-hover` | `#186250` | `#5CC7A2` |
| Text on primary | `text-primary-foreground` | `#FFFFFF` | `#04140E` |
| Primary tint | `bg-primary-tint` | `#E3F1EC` | `#12302A` |
| Text on primary tint | `text-primary-tint-foreground` | `#165A49` | `#8FD6BD` |
| Reward (orange) | `bg-reward` | `#FC5B08` | `#FC6A1F` |
| Reward tint | `bg-reward-tint` | `#FFE8DC` | `#3A2216` |
| Text on reward tint | `text-reward-tint-foreground` | `#B33F00` | `#FFB58C` |
| Gain | `bg-positive` | `#15803D` | `#6FCF97` |
| Loss, error, delete | `bg-destructive` | `#C0392B` | `#E88C7D` |
| Warning | `bg-warning` | `#A16207` | `#E0B34A` |
| Information | `bg-info` | `#2F6690` | `#7FB3DC` |

`text-primary`, `text-reward`, `text-positive`, `text-warning`, `text-info` and
`text-destructive` use slightly darker shades in light mode, so they can be read
as text. That is automatic.

### Colour rules

1. **Emerald means action.** Main buttons, links, the active state, progress and
   the focus ring.
2. **Orange means reward.** XP, streaks, milestones, badges and the bar for
   today. Never a button, never an error.
3. **Gain and loss need more than colour.** Always add ▲ or ▼.
4. **The sidebar follows the theme**: soft emerald with a white active item in
   light mode, near-black navy in dark mode.
5. **Text meets WCAG AA in both themes**: 4.5:1, or 3:1 for large text and icons.
   In light mode, solid orange belongs on a white card or an orange tint; it is
   too faint on the grey page.

## Typography

| Use | Font | Class |
| --- | --- | --- |
| Headings (`h1`–`h4`) | Outfit | automatic, or `font-heading` |
| Everything else | Figtree | automatic |
| Numbers, money, percentages | DM Mono | `font-mono` |

- The fonts load through `next/font` in `app/layout.tsx`, so visitors make no
  request to Google.
- DM Mono is for figures only, not for labels or words. It comes in weights 400
  and 500, so pair it with `font-medium` at most.
- DM Mono has no ₹ sign; Figtree supplies it.
- Write in sentence case. No all-capitals labels and no added letter spacing.
  `sentenceCase()` in `lib/utils.ts` converts API values such as `BEGINNER`.
- The smallest text is `text-xs` (12px).

## Surfaces

- Cards are solid, with a 1px border and `rounded-xl` or `rounded-2xl`.
- No glass, blur, glow, coloured shadow or gradient text.
- Only things that float above the page (menus, dialogs, the mobile drawer) have
  a shadow: `shadow-popover`.

## Screen sizes

Every page must fit from 320px to 2560px wide with nothing cut off, overlapping
or scrolling the whole page sideways.

- Give every grid a base column: `grid grid-cols-1 lg:grid-cols-[minmax(0,1fr)_340px]`.
  Without it, one long row stretches the page on phones.
- The sidebar takes 240px from `lg` up, so card grids inside the app add their
  third and fourth columns at `xl`.
- The landing page shows its full menu from `xl` up and the menu button below that.
- Long filter lists scroll sideways below `lg` instead of pushing the content down.
- Dialogs scroll inside themselves on short screens.

## Motion

Shared values are in `lib/motion.ts` and `globals.css`. Use them instead of new
numbers.

| What | How |
| --- | --- |
| Press | Every `<button>` shrinks to 0.97 and springs back. Add `pressable` to a link or card. Opt out with `data-press="off"` |
| Switch and theme button | The knob or icon squashes while pressed (`squash`, `spring`) |
| Hover | A border or fill change, no movement |
| Dangerous action | `HoldButton`: press and hold for 1.8 seconds; letting go cancels |
| Loading to content | `SkeletonSwap` cross-fades in 200ms (`fade`) |

With `prefers-reduced-motion` on, nothing scales, slides or shimmers. Anything
new needs the same: use `useReducedMotion`, or a CSS media query.

## Loading

- Every page has a skeleton with the same shape as the page, so nothing jumps.
  They are in `components/ui/PageSkeletons.tsx`; change them with the page.
- A skeleton appears after 150ms, so fast loads never show one. In the browser
  it then stays for at least 300ms, so it can't flash.
- Data loaded in the browser: wrap the content in `SkeletonSwap`. A route:
  `loading.tsx` with `RouteSkeleton`. These server-drawn skeletons have the 150ms
  delay but can't promise the 300ms minimum.

## Keyboard

- Every page starts with "Skip to main content", which moves to `<main id="main">`.
- There is one focus ring: 2px emerald with a 2px gap, set once in `globals.css`.
  Don't add your own. If a field sits inside a box, put `outline-none` on the
  field and `focus-box` on the box.
- Dialogs, menus and drawers use `useFocusTrap`: Tab stays inside, Escape closes,
  and the focus goes back to the button that opened it.
- Anything clickable is a `<button>` or a link.
- Quizzes: arrow keys or 1–4 pick an answer, Enter continues and finally submits.
- Header search: `/` or Ctrl+K opens it.
