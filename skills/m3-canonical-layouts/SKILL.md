---
name: m3-canonical-layouts
description: >-
  Material Design 3 (M3) canonical layouts (List-Detail, Feed, Supporting Pane),
  window size classes (Compact, Medium, Expanded, Large, Extra-large),
  multi-pane geometry (fixed/flexible/floating/semi-permanent panes, margins,
  24dp spacers, drag handles), foldable hinge alignment, and adaptive navigation
  (bar, rail, drawer). Use when designing, building, or auditing Material 3,
  Android, or cross-platform responsive multi-pane UIs across phone, foldable,
  tablet, and desktop viewports.
---

# Material Design 3 Canonical Layouts

Adaptive layout reference sourced from Material Design 3 Layout Foundations
(`m3.material.io/foundations/layout/canonical-examples/overview`,
`window-size-classes`, and `pane-layouts`) and Android Compose Material 3
Adaptive docs.

**Scope split:** this skill governs **macro-layout structure, breakpoints,
panes, and adaptive navigation**. For visual styling, color roles, or
non-Material web art direction, pair with the relevant styling skill.

## When to read references

- Designing or auditing a specific canonical pattern (**List-Detail**, **Feed**,
  or **Supporting Pane**), multi-pane resizing, drag handles, or foldable hinge
  postures → read [`references/canonical-patterns.md`](references/canonical-patterns.md).
- Implementing in **Jetpack Compose (M3 Adaptive)** or **Web CSS/HTML** → read
  [`references/implementation.md`](references/implementation.md).

## Workflow

Follow this order when designing a screen or auditing an adaptive layout:

1. **Select the canonical pattern** — classify the screen's information
   relationship using the [Pattern Selection Matrix](#1-pattern-selection-matrix).
2. **Map window size classes** — plan width and height breakpoint transitions
   (Compact through Extra-large) from available window space, never device type
   or orientation alone.
3. **Assign navigation and pane geometry** — pair the adaptive navigation
   container (bar, rail, expanded rail/drawer) with pane counts, fixed/flexible
   sizing, margins, and 24dp spacers.
4. **Apply pattern and posture rules** — load
   [`references/canonical-patterns.md`](references/canonical-patterns.md) for
   exact per-pattern behavior, state preservation on resize, drag handles, and
   foldable hinge handling.
5. **Run the Layout Audit** — verify every item in
   [Before you call it done](#before-you-call-it-done) before delivering design
   or code.

## 1. Pattern selection matrix

Choose the canonical pattern by the relationship between content regions:

| Pattern | Content Relationship | Typical Screens | Compact (`<600dp`) | Expanded+ (`>=840dp`) |
| :--- | :--- | :--- | :--- | :--- |
| **List-Detail** | Parent collection → selected child item (peer-to-detail drill-down) | Email inbox + message, chat list + thread, file browser, settings | 1 pane (toggle list ↔ detail; Back returns to list) | 2 panes side-by-side (optional 3rd extra pane on Large+) |
| **Feed** | Independent scannable items for browsing and discovery | News, social stream, photo gallery, product catalog | 1-column full-width vertical card stack | Multi-column flexible grid (2–4+ columns; featured cards span tracks) |
| **Supporting Pane** | Primary task/focus + secondary context that is **only meaningful alongside the primary content** | Document editor + comments/outline, media player + up-next queue, canvas + inspector/filters | Supporting region sits below focus pane (commonly a bottom sheet) | Focus pane (flexible) + fixed supporting pane (`360dp` Expanded / `412dp` Large+) |

**Decision tie-breaker:** If the secondary pane represents a selectable item
from a peer list, choose **List-Detail**. If the secondary pane annotates,
filters, or assists a single primary workspace, choose **Supporting Pane**.

## 2. Window size classes and geometry

Drive all layout changes from **window dimensions** so multi-window, split
screen, foldables, and resizable desktop windows adapt seamlessly.

### Width breakpoints

| Window Size Class | Width (`dp`) | Typical Form Factor | Margins | Default Panes | Primary Navigation |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Compact** | `< 600` | Portrait phone, closed foldable | `16dp` | 1 | Navigation bar (bottom, 3–5 items) |
| **Medium** | `600 – 839` | Portrait tablet, unfolded foldable | `24dp` | 1 (2 in dense cases) | Navigation rail (leading edge, 3–7 items) |
| **Expanded** | `840 – 1199` | Landscape tablet/foldable, small desktop | `24dp` | 2 | Navigation rail (collapsible/expanded) or drawer |
| **Large** | `1200 – 1599` | Laptop, desktop | `24dp` | 2–3 | Expanded navigation rail or persistent drawer |
| **Extra-large** | `>= 1600` | Wide desktop, external monitor | `24dp` | 2–3 | Expanded navigation rail or persistent drawer |

### Height breakpoints

| Height Class | Height (`dp`) | Guidance |
| :--- | :--- | :--- |
| **Compact** | `< 480` | Landscape phone / short split window: collapse or minimize vertical chrome (compact top app bars, avoid tall stacked bottom chrome). |
| **Medium** | `480 – 899` | Standard portrait phone, small tablet/foldable baseline. |
| **Expanded** | `>= 900` | Tall portrait tablet, unfolded vertical foldable, desktop: ample vertical breathing room. |

## 3. Core pane & spacer rules

- **Always include at least one flexible pane.** Every multi-pane layout needs a
  flexible pane to absorb remaining width as the window resizes.
- **Standard pane spacing:** Use a `24dp` spacer between adjacent panes on
  Expanded+ layouts.
- **Standard fixed-pane & snap widths:** Default fixed panes to `360dp` at
  Expanded (`840–1199dp`) and `412dp` at Large/Extra-large (`>=1200dp`). Both
  `360dp` and `412dp` serve as recommended snap widths for resizable panes so
  nested content preserves familiar compact-screen proportions.
- **Split-pane balance:** Two flexible panes split available body width 50/50
  (accounting for navigation chrome), with the `24dp` spacer centered.
- **Accessible drag handles:** Whenever a spacer embeds a drag handle to resize
  or collapse/expand panes, provide single-pointer alternatives (tap, double-tap,
  or long-press) to cycle snap states without requiring a drag gesture.
- **Foldable hinge awareness:** Align pane boundaries with physical folds/hinges
  so interactive controls and focal content never straddle or sit occluded by a
  hinge or display cutout.

## Before you call it done

Verify every applicable item against the design spec or implementation:

- [ ] **Right pattern chosen**: List-Detail for parent-child collections, Feed
      for discovery grids, Supporting Pane strictly for contextual companion
      content.
- [ ] **Window-driven breakpoints**: Transitions fire on width/height window
      size classes (`<600`, `600–839`, `840–1199`, `1200–1599`, `>=1600dp` width;
      `<480`, `480–899`, `>=900dp` height), not device-type checks.
- [ ] **Adaptive navigation**: Bottom navigation bar on Compact switches cleanly
      to navigation rail on Medium+ and expanded rail/drawer on Large+.
- [ ] **Pane geometry**: At least one flexible pane absorbs free width; margins
      (`16dp` Compact / `24dp` Medium+) and inter-pane spacers (`24dp`) match M3
      defaults; fixed panes use `360dp` (Expanded) or `412dp` (Large+).
- [ ] **Resize & back continuity**: Scaling down from 2 panes to 1 pane preserves
      the active detail/focus state; back navigation in Compact returns cleanly
      from detail to list.
- [ ] **Resizing & foldables**: Drag handles expose single-pointer snap/toggle
      alternatives; pane boundaries respect foldable hinges and cutouts.
- [ ] **Compact height safety**: Layouts remain usable under `<480dp` height
      without vertical chrome crowding out content.

## Provenance and honest gaps

Sourced from Material Design 3 Layout documentation (`canonical-examples`,
`window-size-classes`, `pane-layouts`, `parts-of-layout`) and Android Developers
Jetpack Compose Material 3 Adaptive guides.

- M3 intentionally leaves exact **Feed** column counts, card aspect ratios, and
  editorial span proportions fluid to fit content density rather than mandating
  one rigid grid.
- Web CSS mappings in [`references/implementation.md`](references/implementation.md)
  are practical cross-platform translations of M3 layout mechanics (treating
  `1dp ≈ 1px` at standard CSS density), not official Material Web specs.
