---
name: FinVerse
description: Learn Finance. Build Wealth. Make Better Decisions.
theme: Remix A
colors:
  light:
    sidebar: "#0B4740"
    sidebar-active: "#14645E"
    sidebar-text: "#FFFFFF"
    sidebar-muted: "#C4D9D5"
    page: "#FAFCFD"
    card: "#FFFFFF"
    border: "#DCE5E2"
    text: "#1E2933"
    text-muted: "#64736F"
    primary: "#168765"
    primary-hover: "#127054"
    on-primary: "#FFFFFF"
    primary-tint: "#E2F2EC"
    on-primary-tint: "#0F5F47"
    reward: "#F58220"
    reward-tint: "#FEECDD"
    on-reward-tint: "#944A05"
    gain: "#168765"
    loss: "#C0392B"
  dark:
    sidebar: "#061513"
    sidebar-active: "#14645E"
    sidebar-text: "#EEF5F3"
    sidebar-muted: "#A9BFB9"
    page: "#0A1F1C"
    card: "#102B27"
    border: "#24504A"
    text: "#EEF5F3"
    text-muted: "#9DB3AD"
    primary: "#34C08F"
    primary-hover: "#58D1A7"
    on-primary: "#04140E"
    primary-tint: "#143D33"
    on-primary-tint: "#93E0C2"
    reward: "#F58220"
    reward-tint: "#3B2614"
    on-reward-tint: "#FFBE8A"
    gain: "#34C08F"
    loss: "#F0958A"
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

FinVerse is a calm place to learn about money. A deep teal sidebar (near-black
teal in dark mode) frames the page, content sits on plain cards, green shows what to do
next, and orange draws the eye to a reward or to something that needs attention.

The values live in `frontend/app/globals.css`. Use the token classes in
components (`bg-card`, `text-muted-foreground`), never hex codes.

## Colours

| Role | Class | Light | Dark |
| --- | --- | --- | --- |
| Sidebar | `bg-sidebar` | `#0B4740` | `#061513` |
| Sidebar, active item | `bg-sidebar-accent` | `#14645E` | `#14645E` |
| Sidebar text | `text-sidebar-foreground` | `#FFFFFF` | `#EEF5F3` |
| Sidebar text, quiet | `text-sidebar-muted` | `#C4D9D5` | `#A9BFB9` |
| Page | `bg-background` | `#FAFCFD` | `#0A1F1C` |
| Card | `bg-card` | `#FFFFFF` | `#102B27` |
| Quiet fill (hover, chips) | `bg-secondary` | `#F1F5F6` | `#183934` |
| Border | `border-border` | `#DCE5E2` | `#24504A` |
| Text | `text-foreground` | `#1E2933` | `#EEF5F3` |
| Text, quiet | `text-muted-foreground` | `#64736F` | `#9DB3AD` |
| Primary (green) | `bg-primary` | `#168765` | `#34C08F` |
| Primary, hover | `bg-primary-hover` | `#127054` | `#58D1A7` |
| Text on primary | `text-primary-foreground` | `#FFFFFF` | `#04140E` |
| Primary tint | `bg-primary-tint` | `#E2F2EC` | `#143D33` |
| Text on primary tint | `text-primary-tint-foreground` | `#0F5F47` | `#93E0C2` |
| Reward (orange) | `bg-reward` | `#F58220` | `#F58220` |
| Reward tint | `bg-reward-tint` | `#FEECDD` | `#3B2614` |
| Text on reward tint | `text-reward-tint-foreground` | `#944A05` | `#FFBE8A` |
| Gain | `bg-positive` | `#168765` | `#34C08F` |
| Loss, error, delete | `bg-destructive` | `#C0392B` | `#F0958A` |
| Warning | `bg-warning` | `#F58220` | `#F58220` |
| Information | `bg-info` | `#2F6690` | `#7FB8DC` |
| Current roadmap lesson | `bg-marker` | `#F58220` | `#F58220` |
| Lesson chart, 1st series | `bg-chart-1` | `#168765` | `#22A579` |
| Lesson chart, 2nd series | `bg-chart-2` | `#4A63D0` | `#7488EE` |
| Lesson chart, 3rd series | `bg-chart-3` | `#C2590A` | `#D9752B` |

`text-primary`, `text-reward`, `text-positive`, `text-warning`, `text-info` and
`text-destructive` use slightly darker shades in light mode, so they can be read
as text. That is automatic.

### Colour rules

1. **Green means action, and gain.** Main buttons, links, the active state, progress and
   the focus ring.
2. **Orange means look here.** XP, streaks, milestones, the bar for today, the
   current roadmap lesson and gentle warnings. Never a button, never an error.
3. **Gain and loss need more than colour.** Always add ▲ or ▼.
4. **The sidebar follows the theme**: deep teal with a teal active item in light
   mode, near-black teal with the same teal active item in dark mode.
5. **Text meets WCAG AA in both themes**: 4.5:1, or 3:1 for large text and icons.
   In light mode, solid orange belongs on a white card or an orange tint; it is
   too faint for text, which uses `text-reward` instead. White on the green button
   measures 4.48:1 in light mode, the one accepted exception.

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

## Avatars

- Show a user with `UserAvatar` (`components/profile/UserAvatar.tsx`), always next
  to their name or username. In the community, show the username, never the real name.
- The ten pictures are `public/avatars/1.svg` to `10.svg`. They have a light outline
  like a sticker, so they read on every background. Only the pictures have colours
  of their own (skin, hair, fur); the eight backgrounds are theme colours.
- Frames are rewards, so they are orange. They differ by shape, not by colour. A
  locked frame is shown in grey with how to earn it.

## Screen sizes

Every page must fit from 320px to 2560px wide with nothing cut off, overlapping
or scrolling the whole page sideways.

- Give every grid a base column: `grid grid-cols-1 lg:grid-cols-[minmax(0,1fr)_340px]`.
  Without it, one long row stretches the page on phones.
- The sidebar takes 240px from `lg` up, so card grids inside the app add their
  third and fourth columns at `xl`.
- The landing page shows its full menu from `xl` up and the menu button below that.
- Long filter lists scroll sideways below `lg` instead of pushing the content down.
- Use `ScrollRow` (`components/ui/ScrollRow.tsx`) for any row that scrolls sideways.
  A mouse can't swipe, so it adds arrows and click-and-drag. Don't write
  `overflow-x-auto` rows by hand.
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
- There is one focus ring: 2px green (white on the teal sidebar) with a 2px gap, set once in `globals.css`.
  Don't add your own. If a field sits inside a box, put `outline-none` on the
  field and `focus-box` on the box.
- Dialogs, menus and drawers use `useFocusTrap`: Tab stays inside, Escape closes,
  and the focus goes back to the button that opened it.
- Anything clickable is a `<button>` or a link.
- Quizzes: arrow keys or 1–4 pick an answer, Enter continues and finally submits.
- Header search: `/` or Ctrl+K opens it.
- Pick one from a grid (`OptionGrid`): arrow keys move, Enter or Space chooses.
