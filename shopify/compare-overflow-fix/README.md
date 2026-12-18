# Homepage `#compare`: horizontal scrollbar on phones

Live theme t/59, homepage section `vs` (`<section class="cl cl__section" id="compare">`),
styles in `assets/muto-clinical.css`.

## Symptom

At every width up to 749px the page scrolls sideways: the document is 521px wide
(320, 360, 375, 390 and 414px viewports all measured 521). Hiding only this
section brings the page back to the viewport width.

## Element by element (390px viewport)

| Element | Box | Notes |
|---|---|---|
| `section#compare.cl` | 0–390 | `overflow-x:clip` (≤749px) |
| `div.cl__wrap` | 0–390 | |
| `header.cl-vs__head`, `p.cl-vs__foot` | 20–370 | fine |
| `div.cl-vs__scroll` | 0–390 | `overflow-x:auto`, **`position:static`** |
| `table.cl-vs` | 0–546 | `width:546px`, scrolls inside the wrapper as designed |
| `td > span.cl__vh` ("Yes"/"No" screen-reader text) | up to 521 | **`position:absolute`**: this is what overflows |

## Root cause

`.cl__vh` (visually hidden text) is `position:absolute`. Its containing block is
the nearest positioned ancestor. In the sticky first two columns that is the
sticky cell. In the three columns that scroll it is nothing inside the section,
so it is the page itself. An absolutely positioned box is clipped only by
overflow ancestors that sit between it and its containing block. So
`.cl-vs__scroll { overflow-x:auto }` and `.cl { overflow-x:clip }` both fail to
contain those spans. They keep their place in the 546px table and push the page
out to 521px.

## Fix (one declaration, this section only)

Add to `assets/muto-clinical.css` (end of file):

```css
/* #compare: make the table's scroll box the containing block for the
   absolutely positioned .cl__vh labels, so they scroll with the table
   instead of widening the page. */
#compare .cl-vs__scroll{position:relative}
```

There is no other change: no `overflow-x:hidden`, and no change to sizes,
spacing or the existing `overflow-x:clip`.

## Verified (rule injected into the live homepage, Chromium)

| Viewport | Page width before | after | Table scroll width | Section pixels |
|---|---|---|---|---|
| 320 / 360 / 375 / 390 / 414 | 521 | = viewport | 546, unchanged | identical |
| 600 / 699 / 700 / 720 / 749 | = viewport | = viewport | unchanged | identical* |
| 750 / 768 / 820 / 1024 | = viewport | = viewport | unchanged | identical |
| 1280 / 1440 / 1920 | = viewport | = viewport | 1040, unchanged | identical |

The table still scrolls sideways inside its wrapper, and the claim and MUTO
columns stay pinned (the label stays at left 20px with the table scrolled 200px).

\* 600px once showed a pixel difference that also comes and goes across repeated
runs with no change at all, so it is page noise, not this rule.
