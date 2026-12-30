# Material Design 3 Canonical Patterns — Detailed Reference

Per-pattern behavior, pane taxonomy, resizing mechanics, and foldable posture
adaptation for the three M3 canonical layouts.

## 1. List-Detail

Separates a browsable **list pane** (parent collection) from a **detail pane**
(selected child item), with an optional **extra pane** for tertiary actions or
context on wider displays.

### Breakpoint behavior

| Breakpoint | Visible Panes | Sizing & Layout Behavior |
| :--- | :--- | :--- |
| **Compact** (`<600dp`) | 1 pane | Shows either list or detail. Selecting a list item transitions to detail; system Back returns to list. |
| **Medium** (`600–839dp`) | 1 pane recommended (2 in dense contexts) | Defaults to single-pane navigation like Compact to prevent cramped columns; can show 2 panes only when list items and detail content remain readable. |
| **Expanded** (`840–1199dp`) | 2 panes | List pane + detail pane side-by-side separated by a `24dp` spacer. Either fixed list (`360dp`) + flexible detail, or 50/50 flexible split. |
| **Large** (`1200–1599dp`) | 2–3 panes | Fixed list defaults to `412dp` + flexible detail; can surface an optional 3rd extra pane (e.g., side sheet / thread context). |
| **Extra-large** (`>=1600dp`) | 2–3 panes | Same multi-pane structure with generous reading measure and persistent expanded navigation rail or drawer. |

### Continuity & state rules

- **Resize continuity (2 panes → 1 pane):** When an Expanded window shrinks to
  Compact while an item is selected, keep the **detail pane** active rather than
  resetting the user back to the list.
- **Resize continuity (1 pane → 2 panes):** Expanding from a detail view reveals
  the list pane alongside it with the active item visibly highlighted/selected.
- **Active selection indicator:** Whenever both panes are visible, always show a
  clear selected state on the active list row so the user sees which item drives
  the detail pane.

## 2. Feed

Presents equivalent, scannable content cards in a flexible grid optimized for
rapid visual exploration and discovery.

### Breakpoint behavior

| Breakpoint | Grid Structure | Card & Content Behavior |
| :--- | :--- | :--- |
| **Compact** (`<600dp`) | Single-column vertical stack | Cards span full pane width (minus `16dp` margins), behaving like a standard vertical list. |
| **Medium** (`600–839dp`) | Multi-column grid (typically 2–4 equal-width columns) | Cards rearrange horizontally across columns with `24dp` margins; related items group under section headers. |
| **Expanded** (`840–1199dp`) | Wider multi-column grid | Increases column count or card breathing room; lead/featured cards can span multiple columns for editorial hierarchy. |
| **Large & Extra-large** (`>=1200dp`) | Multi-column grid + persistent navigation | Preserves readable card proportions and comfortable gutters rather than stretching individual cards awkwardly wide; combine asymmetric/featured spans with standard grid tracks. |

### Feed composition guidance

- **Vary spans intentionally:** Highlight hero stories or featured collections
  by spanning multiple grid columns while keeping sibling discovery cards uniform.
- **Keep card width bounded:** On Extra-large screens, add columns, cap content
  container max-width, or introduce a complementary rail/filter pane rather than
  stretching single cards across 1600dp+.
- **Consistent gutters and section grouping:** Group related feed items under
  clear section headers and maintain uniform horizontal/vertical spacing so eye
  scanning stays effortless across resizes.

## 3. Supporting Pane

Focuses attention on a single **focus (main) pane** that occupies the majority
of the viewport, paired with a **supporting pane** holding contextual tools,
comments, metadata, filters, or related queues.

### Breakpoint behavior

| Breakpoint | Supporting Pane Placement | Sizing & UI Pattern |
| :--- | :--- | :--- |
| **Compact** (`<600dp`) | Below the focus pane | Flexible full width. Commonly surfaced as a collapsible **bottom sheet** (or horizontally scrollable card strip below focus content) so primary work stays unobstructed. |
| **Medium** (`600–839dp`) | Below the focus pane | Flexible full width; bottom sheet or stacked lower region preserves focus pane width. |
| **Expanded** (`840–1199dp`) | Leading or trailing side (beside focus pane) | Fixed supporting pane width (`360dp`) alongside a flexible focus pane, separated by a `24dp` spacer. |
| **Large & Extra-large** (`>=1200dp`) | Leading or trailing side | Fixed supporting pane width defaults to `412dp` (or `360dp` if compact utility content fits better) alongside a flexible focus pane; optional extra pane available if workflow demands it. |

### Supporting pane rules

- **Dependence test:** Supporting content must directly relate to the active
  focus content (e.g., document outline, revision comments, video queue, map
  place details). If it navigates between independent items, use List-Detail.
- **Preserve primary dominance:** The focus pane remains visually and spatially
  dominant across every breakpoint; allow collapsing the supporting pane when
  the user wants distraction-free focus.

## 4. Pane taxonomy & interactive resizing

Material 3 categorizes panes by how they size and persist:

| Pane Type | Sizing / Persistence | Typical Usage |
| :--- | :--- | :--- |
| **Fixed pane** | Constant default width (`360dp` Expanded, `412dp` Large+) | List pane, supporting pane, side sheets, low-density navigation/utility lists |
| **Flexible pane** | Expands/shrinks to fill remaining window width (at least one required per layout) | Detail pane, focus workspace, feed grid, 50/50 split panes |
| **Floating pane** | Small elevated container hovering above larger panes | Non-modal utility overlays, temporary dialogs, floating tool panels |
| **Semi-permanent pane** | Persists alongside primary content while toggled open, dismissible on demand | Collapsible inspector, comments drawer, persistent filter panel |

### Drag handles & snap behavior

- Embed a **drag handle** inside the `24dp` spacer between adjacent panes when
  users benefit from adjusting pane proportions.
- **Fixed + flexible layouts:** Dragging or activating the drag handle can
  expand/collapse the fixed pane between single-pane focus and two-pane view, or
  snap to standard widths (`360dp`, `412dp`).
- **Flexible + flexible layouts:** Users can freely resize the split ratio or
  snap back to 50/50.
- **Accessibility requirement:** Never make dragging the sole resize mechanism.
  Support tap, double-tap, or long-press on the drag handle to toggle or cycle
  through defined snap anchors (and expose semantic actions for keyboard/switch
  access).

## 5. Foldable devices & hardware postures

- **Respect the fold/hinge boundary:** Treat a vertical hinge as the natural
  pane divider in two-pane layouts (List-Detail or Supporting Pane) so each
  pane sits cleanly on its own display half.
- **Avoid splitting interactive elements:** Keep buttons, text inputs, media
  players, and cards clear of the hinge crease and camera cutouts.
- **Posture-aware adaptation:**
  - *Book posture (vertical hinge):* Maps naturally to side-by-side two-pane
    layouts with the spacer aligned to the hinge bounds.
  - *Tabletop posture (horizontal hinge):* Maps naturally to top-and-bottom
    split layouts (e.g., focus media/canvas on the upper half, supporting
    controls or queue on the lower half).
