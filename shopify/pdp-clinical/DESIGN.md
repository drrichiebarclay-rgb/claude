# DESIGN.md: MUTO clinical product page

## Brand overview
MUTO makes NAD+ Cellular Complex, a science-led longevity supplement founded by a cell biologist. Buyers are mid-life, sceptical and well-read. They want evidence, not hype. The product page reads like a lab dossier: calm, exact and confident.

## Design thesis
"Clinical dossier." A white page with fine rules and a strict grid. Every box has square corners. The trust comes from real numbers, named scientists and certificates, never from decoration. Applies to `templates/product.muto-nad-clinical.json` and the `muto-clin-*` sections, styled by `assets/muto-clinical.css` (all scoped under `.cl`).

## Colors
- Paper `#ffffff`: default background
- Field `#f3f3f1`: alternate section background (`.cl--field`)
- Ink `#242223`: text, rules at 16% opacity (`rgba(36,34,35,.16)`), dark sections (`.cl--ink`)
- Ink 2 `#5a5758`: secondary text
- Signal `#c9ffb7` (MUTO mint): used sparingly, only for a single "best value" marker or a key highlight. Never as a large fill.

## Typography
- Neue Haas Grotesk Display Pro (400/500) for headings and body. Headings are in sentence case at weight 500, with tight tracking (-0.025em). The site-wide uppercase rule is overridden inside `.cl`.
- Sometype Mono for data only: specs, units, labels, table column heads, citations and dates.
- No italics. Quotes are set as plain large type with no quote marks or indent.

## Spacing and composition
- Max width 1360px. Section head: a two-column grid with the heading on the left and the intro on the right, then a full-width rule.
- Generous vertical rhythm between sections. Fine 1px rules separate rows. No cards with shadows.
- Lists of facts use tables or definition rows, never icon grids.

## Components
- Buy box: gallery (photo first, never a promo graphic), title, mono spec line, outcome rows, plan cards (square, 1px border, a 2px ink border when selected), kit rows, a full-width ink CTA, a one-time purchase text link, a three-cell assurance strip, and accordions.
- Evidence: horizontal bars and one big figure card.
- Data tables: `.cl-table` with a mono header and grouped rows.
- Protocol: timeline steps, on a dark background.
- People: grayscale portraits in a grid, then the founder block.
- FAQ: sticky heading on the left, accordions on the right.

## Dos and Don'ts
- Do: `border-radius: 0` everywhere. Use real photos and real numbers. Cite sources.
- Do: keep every string and image editable through section settings or blocks.
- Don't: eyebrow labels above every heading, badges, emoji, gradients, glows, tilted images, decorative blobs, section numbering or "AI-looking" icon rows.
- Don't: more than one mint accent in a viewport.
- Don't: put the offer in a promo graphic. Offers live in the plan cards as text.

## Motion
Minimal. Evidence bars grow (scaleX) once when they scroll into view. Accordions open instantly. A sticky add-to-cart bar slides in when the main CTA leaves the screen. All motion is off under `prefers-reduced-motion`.
