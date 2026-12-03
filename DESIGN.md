---
name: Wallet Control
description: The month's money in one luminous card, on a periwinkle-to-peach daylight sky.
colors:
  periwinkle-sky: "#c7d3fb"
  periwinkle-sky-night: "#0f1531"
  sky-haze: "#dfe3fa"
  sky-haze-night: "#191a35"
  peach-dusk: "#f6d9c6"
  peach-dusk-night: "#2a1b24"
  glass-card: "rgba(255,255,255,.80)"
  glass-card-night: "rgba(24,27,44,.82)"
  glass-card-soft: "rgba(255,255,255,.62)"
  glass-card-soft-night: "rgba(36,40,62,.7)"
  field-white: "#ffffff"
  field-white-night: "#181b2c"
  soft-mist: "#f1f3fb"
  soft-mist-night: "#232842"
  hairline: "rgba(20,24,40,.09)"
  hairline-night: "rgba(255,255,255,.09)"
  rule-line: "rgba(20,24,40,.16)"
  rule-line-night: "rgba(255,255,255,.18)"
  ink: "#14161f"
  ink-night: "#eef0f8"
  muted-ink: "#585e72"
  muted-ink-night: "#a6acc2"
  cobalt: "#3f63e8"
  cobalt-night: "#8aa2ff"
  balance-deep: "#3f62ea"
  balance-mid: "#5a7cf2"
  balance-light: "#a9bcfb"
  balance-deep-night: "#2c45b8"
  balance-mid-night: "#4c67d6"
  balance-light-night: "#7389e6"
  heavy-day-orange: "#e9773a"
  heavy-day-orange-night: "#ff9c66"
  peach-chip: "#fde3d3"
  peach-chip-night: "#4a2b22"
  peach-chip-ink: "#9a4517"
  peach-chip-ink-night: "#ffc4a3"
  loss-red: "#c43b3b"
  loss-red-night: "#ff8080"
  gain-green: "#18875c"
  gain-green-night: "#5fd6a0"
  pill-black: "#111216"
  pill-black-night: "#f3f4f9"
  pill-black-ink: "#ffffff"
  pill-black-ink-night: "#111216"
typography:
  display:
    fontFamily: "Brygada 1918, Georgia, serif"
    fontSize: "clamp(46px, 5.4vw, 72px)"
    fontWeight: 400
    lineHeight: 1
    letterSpacing: "-0.01em"
  headline:
    fontFamily: "Brygada 1918, Georgia, serif"
    fontSize: "clamp(30px, 3.4vw, 40px)"
    fontWeight: 400
    lineHeight: 1.05
    letterSpacing: "-0.01em"
  headline-section:
    fontFamily: "Brygada 1918, Georgia, serif"
    fontSize: "30px"
    fontWeight: 400
    lineHeight: 1.1
    letterSpacing: "-0.01em"
  figure:
    fontFamily: "Brygada 1918, Georgia, serif"
    fontSize: "clamp(26px, 2.6vw, 32px)"
    fontWeight: 400
    lineHeight: 1.1
    fontFeature: "tnum"
  title-serif:
    fontFamily: "Brygada 1918, Georgia, serif"
    fontSize: "21px"
    fontWeight: 400
    lineHeight: 1.2
  figure-small:
    fontFamily: "Brygada 1918, Georgia, serif"
    fontSize: "21px"
    fontWeight: 500
    fontFeature: "tnum"
  title:
    fontFamily: "Onest, system-ui, sans-serif"
    fontSize: "17px"
    fontWeight: 600
  body:
    fontFamily: "Onest, system-ui, sans-serif"
    fontSize: "15px"
    fontWeight: 400
    lineHeight: 1.5
  button:
    fontFamily: "Onest, system-ui, sans-serif"
    fontSize: "14.5px"
    fontWeight: 600
  label:
    fontFamily: "Onest, system-ui, sans-serif"
    fontSize: "13px"
    fontWeight: 500
  caption:
    fontFamily: "Onest, system-ui, sans-serif"
    fontSize: "12.5px"
    fontWeight: 500
rounded:
  bar: "3px"
  field: "14px"
  note: "18px"
  panel: "22px"
  tip: "24px"
  sheet: "30px"
  pill: "999px"
spacing:
  xs: "4px"
  sm: "8px"
  md: "12px"
  lg: "18px"
  xl: "28px"
components:
  button-primary:
    backgroundColor: "{colors.pill-black}"
    textColor: "{colors.pill-black-ink}"
    typography: "{typography.button}"
    rounded: "{rounded.pill}"
    padding: "0 18px"
    height: "44px"
  button-secondary:
    backgroundColor: "{colors.field-white}"
    textColor: "{colors.ink}"
    typography: "{typography.button}"
    rounded: "{rounded.pill}"
    padding: "0 18px"
    height: "44px"
  button-secondary-hover:
    backgroundColor: "{colors.soft-mist}"
  button-small:
    rounded: "{rounded.pill}"
    padding: "0 14px"
    height: "36px"
  input-field:
    backgroundColor: "{colors.field-white}"
    textColor: "{colors.ink}"
    rounded: "{rounded.field}"
    padding: "0 14px"
    height: "44px"
  nav-item:
    textColor: "{colors.muted-ink}"
    rounded: "{rounded.pill}"
    padding: "0 14px"
    height: "44px"
  nav-item-active:
    backgroundColor: "{colors.pill-black}"
    textColor: "{colors.pill-black-ink}"
  balance-card:
    backgroundColor: "{colors.balance-deep}"
    textColor: "{colors.pill-black-ink}"
    typography: "{typography.display}"
    rounded: "{rounded.sheet}"
    padding: "26px 26px 18px"
  balance-panel:
    backgroundColor: "{colors.field-white}"
    textColor: "{colors.ink}"
    rounded: "{rounded.panel}"
    padding: "16px 18px 12px"
  attention-card:
    backgroundColor: "{colors.glass-card}"
    textColor: "{colors.ink}"
    typography: "{typography.title-serif}"
    rounded: "{rounded.tip}"
    padding: "18px"
  attention-tag:
    backgroundColor: "{colors.peach-chip}"
    textColor: "{colors.peach-chip-ink}"
    typography: "{typography.caption}"
    rounded: "{rounded.pill}"
    padding: "4px 10px"
  work-sheet:
    backgroundColor: "{colors.glass-card}"
    textColor: "{colors.ink}"
    rounded: "{rounded.sheet}"
    padding: "clamp(16px, 2.4vw, 28px)"
  category-pill:
    textColor: "{colors.ink}"
    rounded: "{rounded.pill}"
    padding: "3px 10px"
  status-chip:
    backgroundColor: "{colors.glass-card-soft}"
    textColor: "{colors.muted-ink}"
    rounded: "{rounded.pill}"
    padding: "6px 12px"
---

# Design System: Wallet Control

## Overview

**Creative North Star: "The Daylight Ledger"**

Wallet Control is a personal ledger held up to a soft morning sky. The ground is a periwinkle-to-peach daylight gradient; on it float white glass cards with generous, pebble-like corners, and one luminous cobalt card that carries the month's balance in a large editorial serif with the month drawn beneath it day by day. Everything else is quieter than that card: the work area is a single big glass sheet, actions are black pills, and attention is flagged with small peach chips rather than red banners.

The pairing is literary money over a calm grotesk interface. Brygada 1918 sets every figure and heading that a person reads as a statement ("R$ 8.147,80", "Você guardou 78%…"); Onest carries every control, label and table cell. Density is moderate: a desktop-first working tool with a left rail, roomy 44px targets, and tables that stack into label/value rows on a phone. Night mode is the same world at dusk: an ink-blue sky, smoky glass, and the accent lifting to a pale cobalt; every color is declared once with `light-dark()` so the two modes never drift apart.

The visual reference (Behance "Mira – AI Finance App") is binding as a style source only: its gradient, glass, serif numerals and black pills, never its name, logo or copy.

**Key Characteristics:**
- Periwinkle-to-peach gradient ground; never a flat grey app background.
- One luminous balance card per screen, cobalt gradient, serif display figure.
- White glass cards (blur 14–18px, 80% white) with a soft, blue-tinted drop shadow.
- Black pill primary actions, white pill secondary actions, pill navigation.
- Brygada 1918 for money and headings, Onest for UI, tabular figures on every amount.
- Spending drawn as daily bars: cobalt by default, orange for the heaviest days.
- Fixed category colors appear only as small dots, tinted pills and progress bars.

## Colors

A cool daylight palette (periwinkle, glass white, cobalt) warmed at its edges by peach and a single hot orange, with black reserved for action.

### Primary
- **Balance Cobalt** (`cobalt`; night `cobalt-night`): the system accent. Daily spending bars, budget progress fills, the trio labels (Entrou / Gastou / Investiu), the italic "Control" of the wordmark, focus rings, caret, checkbox accent.
- **Balance Gradient** (`balance-deep` → `balance-mid` → `balance-light`, 160deg; night counterparts): only on the balance card, with white text and a soft white radial glow in its top-right corner.

### Secondary
- **Heavy-Day Orange** (`heavy-day-orange`): the heaviest spending days in the daily bars, the "Dia mais pesado" figure, outflow bars in the Ano view, saving/slow status dots.
- **Peach Chip** (`peach-chip` with `peach-chip-ink`): attention tags on the right-hand cards and the warning note in the invoice tab. Warm, not alarming.

### Tertiary (semantic)
- **Loss Red** (`loss-red`): negative amounts, over-budget bar fills, error status dot.
- **Gain Green** (`gain-green`): positive amounts, "Tudo certo" tag, saved status dot.
- **Category colors**: a fixed map per category (Moradia orange, Alimentação mustard, Transporte blue, Saúde red, and so on) plus a 12-color sequence for user-created categories. They are data identity, not decoration: shown as an 8px dot, a pill tinted 16% into white with a 38% border, a 4px inset stripe on the category select, and the bar in "Para onde foi o dinheiro".

### Neutral
- **Periwinkle Sky / Sky Haze / Peach Dusk**: the three stops of the page gradient (175deg, 0% / 45% / 100%); peach dusk also fills `html` so overscroll never shows white.
- **Glass Card** and **Glass Card Soft**: translucent white surfaces for cards, the work sheet, the month switcher, the mobile tab bar, rail hover and status chips.
- **Field White**: inputs, selects, secondary buttons, the white panel inside the balance card.
- **Soft Mist**: quiet insets: notes, the budget side panel, empty states, progress tracks, neutral pills, button hover.
- **Ink** and **Muted Ink**: text and secondary text. Muted ink handles labels, table headers, ticks and inactive navigation.
- **Hairline** and **Rule Line**: table row dividers and form separators (hairline); field borders, header rules and dashed future-day markers (rule line).
- **Pill Black** with **Pill Black Ink**: primary buttons, active navigation, the pressed segment, the toast. Inverts to near-white on near-black at night.

### Named Rules
**The One Luminous Card Rule.** The cobalt balance gradient appears once per screen, on the balance card. No other surface gets a saturated fill; everything else is glass, white or mist.

**The Peach Not Red Rule.** Things that need the owner's attention (over budget, uncategorized, next month's installments) are flagged with a peach chip. Red is reserved for the numbers themselves: negative amounts and over-budget bar fills.

**The Category Owns Its Color Rule.** Category colors never become UI chrome. They appear only attached to their category, as dot, tinted pill, stripe or bar.

## Typography

**Display Font:** Brygada 1918 (with Georgia, serif)
**Body Font:** Onest (with system-ui, sans-serif)

**Character:** An old-style, slightly bookish serif for money and statements, set at regular weight with a hair of negative tracking, against a clean, friendly grotesk for every control. The serif makes the balance feel written down rather than computed.

### Hierarchy
- **Display** (400, clamp 46–72px, line-height 1): the balance figure on the balance card. One per screen, never wraps.
- **Headline** (400, clamp 30–40px, 1.05): the page title in the top bar (tab name).
- **Headline Section** (400, 30px, 1.1): `h2` section titles inside the work sheet.
- **Figure** (400, clamp 26–32px, 1.1, tabular): standalone totals such as invoice and budget figures.
- **Title Serif** (400, 21px, 1.2): the sentence on an attention card ("Você guardou 78%…"). **Figure Small** (500, 21px, tabular) sets the Entrou / Gastou / Investiu amounts.
- **Title** (Onest 600, 17px): `h3` group headings ("Para onde foi o dinheiro").
- **Body** (Onest 400, 15px, 1.5): running UI text; table cells at 14.5px, 13px on phones.
- **Button** (Onest 600, 14.5px); small buttons 500 at 13px.
- **Label** (Onest 500, 13px, muted): form labels above fields. **Caption** (500–600, 12.5px): table headers, trio labels, tags, chips, tick numbers (11px).
- **Inputs** use 16px so phones never zoom on focus.

### Named Rules
**The Serif Speaks Money Rule.** Any amount a person reads as the answer (balance, totals, trio values) and any page or section heading is Brygada 1918. Amounts inside tables and forms stay in Onest with tabular figures so columns align.

**The Tabular Figures Rule.** Every amount uses `font-variant-numeric: tabular-nums` and `white-space: nowrap`; a currency value is never split across lines.

## Layout

Desktop-first app shell: a 232px sticky left rail (wordmark, five tabs with drawn 20px line icons, save-status chip pinned to the bottom) and a main column capped at 1280px with `clamp(16px, 3vw, 40px)` side padding. The top bar holds the page title on the left and a glass pill month switcher on the right.

The first band is the summary: a two-column grid (1.9fr / 1fr, 18px gap) with the balance card on the left and a stack of attention cards (14px gap) on the right. Below it, the active tab's content lives in one large glass work sheet. Inside, forms use a five-column grid that aligns fields to their bottoms, tables run full width, and the budget tab adds a 290px side panel (28px gap).

Spacing runs on a loose 4px base: 4 / 8 / 12 / 18 / 28, with 14px, 20–22px used between summary blocks. Targets are 44px minimum (36px for small inline buttons, 48px in the mobile tab bar).

Responsive steps: at 1100px the summary collapses to one column and the attention cards tile in an auto-fit grid (min 240px). At 900px the rail disappears, a floating glass pill tab bar docks 12px above the bottom edge, forms drop to two columns, and the side panel stacks. At 600px tables marked `.stack` become label/value rows, the trio becomes right-aligned rows, the month switcher spans the width, and tab-bar labels hide to icons only.

## Elevation & Depth

Depth comes from translucency first and a single soft shadow second. Cards are 80% white glass with `backdrop-filter: blur(14–18px)` over the gradient, lifted by one shared, blue-tinted ambient shadow; nothing is hard-edged or offset. The balance card alone gets a stronger cobalt glow beneath it. Insets (notes, side panel, empty states) go down rather than up: they are filled with soft mist and carry no shadow.

### Shadow Vocabulary
- **Glass Lift** (`0 12px 32px -12px rgba(46,58,120,.22), 0 2px 6px rgba(46,58,120,.06)`; night `rgba(0,0,0,.55)` / `rgba(0,0,0,.3)`): every glass surface: attention cards, work sheet, month switcher, tab bar, toast.
- **Cobalt Glow** (`0 22px 48px -18px rgba(52,82,214,.55)`): the balance card only.

### Named Rules
**The Glass Over Sky Rule.** Raised surfaces are translucent and blurred so the gradient reads through them; an opaque white card with a grey shadow breaks the world.

## Shapes

Soft, pebble-like geometry. Large containers are deeply rounded (30px for the balance card and work sheet, 24px for attention cards, 22px for inner panels, the side panel, the drop zone and empty states), fields are moderately rounded (14px), and every interactive thing a finger presses is a full pill: buttons, nav items, the month switcher, chips, tags, category pills, the tab bar, progress bars and the toast. Daily bars have 3px tops. Borders are rare and 1px: field outlines, secondary-button outlines, table rules. The only dashed lines are the invoice drop zone (1.5px, periwinkle) and the not-yet-happened days on the daily bar chart.

## Components

### Buttons
Confident, black and round.
- **Shape:** full pill (999px), 44px tall, 18px side padding.
- **Primary:** pill black with white text and a matching border; hover lightens to graphite (`#2a2c35`, white at night).
- **Secondary:** field white with a 1px rule-line border and ink text; hover fills soft mist.
- **Small:** 36px tall, 14px padding, 13px weight 500; used for row actions (Editar / Excluir).
- **Press:** `scale(.98)`; transitions on background and transform at 150ms. Disabled at 45% opacity.
- **Segmented choice** (Despesa / Receita / Investimento): transparent pills; the pressed one is pill black.

### Chips and Tags
- **Attention Tag:** peach chip, peach-ink text, 12px weight 600, pill; the green "ok" variant uses a pale mint fill with gain-green text.
- **Status Chip:** glass-soft pill at 12.5px with a 7px status dot (green saved, orange saving/slow, red error, muted local-only).
- **Category Pill:** 12px pill, fill = category color 16% into white, border = category color at 38%, ink text, led by an 8px dot.

### Cards / Containers
- **Attention Card:** glass card, 24px radius, 18px padding, Glass Lift, a serif 21px sentence, and a row with a black pill action and a tag.
- **Work Sheet:** one glass sheet, 30px radius, `clamp(16px, 2.4vw, 28px)` padding, holds each tab's content.
- **Note:** soft-mist strip, 18px radius, 14px text with an action at the right; peach variant for invoice warnings.
- **Empty State:** soft-mist block, 20px radius, 32px padding, centered muted text.

### Inputs / Fields
- **Style:** field white, 1px rule-line border, 14px radius, 44px tall, 16px text; labels sit above in 13px muted Onest with a 6px gap.
- **Focus:** a 2px cobalt outline offset 2px (shared by every focusable element via `:focus-visible`).
- **Category select:** tinted 10% with the category color plus a 4px inset stripe on the left.
- **Drop zone:** 22px radius, 1.5px dashed periwinkle border on a translucent periwinkle fill; serif 24px heading; cobalt border and stronger fill while a file is dragged over.

### Navigation
- **Rail (desktop):** pill links, 44px tall, 20px line icons, muted ink at rest; hover fills glass-soft; the current tab is pill black.
- **Tab bar (≤900px):** floating glass pill docked 12px from the screen edges, five icon+label items (labels hide at ≤600px), current item pill black.
- **Month switcher:** glass pill with chevron buttons, the month name in 15px weight 600, and "Hoje".

### Balance Card (signature)
The heart of the system. Cobalt gradient, 30px radius, white "Sobrou em …" label, the display-size serif balance, a one-line summary, then an inset white panel (22px radius; dark ink-blue at night) holding the Entrou / Gastou / Investiu trio and the daily spending bars: 88px tall, 3px gaps, cobalt at 85% opacity, the heaviest days in orange, empty days as hairline stubs, future days as a dashed baseline, tick labels every five days, and a footer naming the heaviest day. Bars grow from the baseline on render (700ms, `cubic-bezier(.16,1,.3,1)`, 14ms stagger per day) only when reduced motion is not requested.

### Tables
Full-width, 14.5px, header cells in 12.5px muted text over a rule line, rows divided by hairlines with a faint cobalt wash on hover, amounts right-aligned and tabular. On phones, `.stack` tables become label/value rows.

## Do's and Don'ts

### Do:
- **Do** keep the periwinkle-to-peach gradient as the page ground in both modes, and fill `html` with peach dusk.
- **Do** declare every new color once in `:root` with `light-dark(light, night)`.
- **Do** set the month's balance as the single display-size serif figure, inside the one cobalt balance card.
- **Do** use pill black for the primary action and active navigation, and field-white pills for secondary actions.
- **Do** flag attention with a peach chip on a glass card, and reserve red for negative amounts and over-budget fills.
- **Do** keep category colors attached to their category (dot, tinted pill, stripe, bar).
- **Do** use tabular figures and `nowrap` on every amount, 44px minimum targets, and 16px input text.
- **Do** gate entrance motion behind `prefers-reduced-motion: no-preference`.

### Don't:
- **Don't** add a second saturated gradient card or a row of equal stat tiles; the balance card is the summary.
- **Don't** use opaque grey cards or hard, offset shadows; surfaces are blurred glass with the soft Glass Lift shadow.
- **Don't** set amounts that answer a question in Onest at display size, or headings in the grotesk.
- **Don't** use category colors for buttons, backgrounds or navigation.
- **Don't** reuse the reference's name, logo or copy; it is a style reference only.
