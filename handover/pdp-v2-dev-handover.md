# MUTO — new PDP (v2) dev handover

Date: 8 December 2026 (third export: adds the cart drawer restyle and its dynamic saving banner)
Store: muto.co (`c0xuhb-9e.myshopify.com`)

## 1. What this is

A new product page for NAD⁺ Cellular Complex has been built in a draft theme. It is to become the **main PDP**. The page that is the main PDP today moves to the **`-2` URL**.

| | Theme ID | Role |
|---|---|---|
| Draft (all work is here) | `206287176027` | Unpublished |
| Live | `205982826843` | Published |

Preview of the new page:
https://muto.co/products/muto-nad-cellular-complex?view=muto-nad-bf-offer-v2&preview_theme_id=206287176027

Nothing has been published. No product, menu or page records have been changed for this work.

## 2. Go-live: the URL swap

| URL | Product ID | Today | After go-live |
|---|---|---|---|
| `/products/muto-nad-cellular-complex` (Active) | `10933073412443` | template `muto-nad-bf-premium` | template **`muto-nad-bf-offer-v2`** |
| `/products/muto-nad-cellular-complex-2` (Unlisted) | `10933073641819` | template `muto-nad-bf` | template **`muto-nad-bf-premium`** (today's main PDP) |

Steps:

1. Get the theme files live (section 4), with the press page left out (section 3).
2. Set product `10933073412443` → theme template `muto-nad-bf-offer-v2`.
3. Set product `10933073641819` → theme template `muto-nad-bf-premium`.
4. Run the QA list in section 9.

Things to know before doing it:

- **Do not rename the template file.** Several snippets switch on the suffix: `template.suffix contains 'muto-nad-bf-offer'` (buy box copy, plans, rating, style sections, `muto-buy-extras`, `muto-bf-mars`, `muto-bf-head`) and `template.suffix == "muto-nad-bf-offer-v2"` (`muto-bf-jobs`). Assign the template by suffix; keep the filename.
- **The `-2` product's current page is displaced.** It uses `muto-nad-bf` today. If anything still links to that design (ads, emails), it needs a new home. Owner to confirm.
- **The `-2` product is Unlisted.** Confirm whether it should stay unlisted once it carries the old main design.
- Both products share the same two selling plans (`694898458971` 1-month, `694898491739` 3-month).

## 3. Excluded from this handover: the press page

The draft theme also holds an unfinished press page. **It must not go live with this work.** It is exactly three files, all new:

```
templates/page.press.json
sections/muto-press.liquid
sections/muto-press-kit.liquid
```

No other changed file references them, no Shopify page is assigned to the template, and no menu links to it. Leave these three files out of whatever is deployed.

## 4. Getting the files live

The draft differs from live in 86 files: 16 new, 70 modified, none removed. Full list in the appendix.

Recommended route:

1. Duplicate the draft theme (`206287176027`).
2. Delete the three press files from the duplicate.
3. QA the duplicate, then publish it.

This keeps the original draft intact for the press page work to continue.

Note on the file list: 83 of the 86 entries come from comparing file checksums between the two themes, transcribed by hand from the API. The bottle, creatine and socks product templates were added afterwards, from a later copy edit. Confirm with `shopify theme pull` on both themes and a local diff before deploying.

**Other work riding along in the draft.** The draft is not only the PDP. It also contains:

- A research page (`templates/page.research.json`, `sections/muto-research-*.liquid`, `assets/muto-research.css`, `snippets/muto-chat-bank.liquid`). It has one unresolved report from the owner: a blue line appears when clicking something on the page. Not reproduced in Chrome.
- Edits to `templates/index.json`, `sections/muto-menu.liquid`, `sections/header-group.json`, `assets/custom.css`, `sections/muto-blog-carousel.liquid` and several page templates that predate the PDP work.

Owner to confirm these are all meant to ship together. Only the press page has been explicitly excluded.

## 5. Blocker before the new PDP can take orders

**The page advertises a price the store cannot yet charge.** It shows "£45 a month for your first 3 months, then £60 a month · Save 35%". No selling plan with that structure exists. It needs a Skio plan of £45 × 3 then £60 on the 1-Month Supply before the template is assigned to the live product.

Once the plan exists, check that the buy box, sticky bar, top bar and cart all show the same price, and that the cart banner reads "Save 35% for 3 months + welcome kit included" (see the cart drawer notes in section 7).

## 6. The new page

Template: `templates/product.muto-nad-bf-offer-v2.json`. It is at Shopify's limit of **25 sections**, so nothing more can be added as a section. The trust section is therefore rendered inside the `board_anchor` custom-liquid section.

Section order, top to bottom:

| Key | Type | What it is |
|---|---|---|
| `bf_style` | `muto-bf-style` | Base styles |
| `head_styles` | custom-liquid | Renders the buy box snippets; holds all v2 CSS overrides |
| `bf_bar` | custom-liquid | Rotating green top bar and sticky add-to-cart bar |
| `buy` | `muto-pdp-v2-buy` | Gallery, heading, plans, welcome kit, add to cart |
| `reviews_ticker` | `muto-ticker` | Review quotes ticker |
| `ag1_plans` | custom-liquid | "As seen in" logos (`muto-bf-jobs`) |
| `early`, `nav`, `v3_lower` | custom-liquid / `muto-section-nav` | Offer data, section nav pills, compare markup |
| `benefits` | `muto-benefit-cards` | Five benefit cards with graded photos |
| `board_anchor` | custom-liquid | Trust and quality section (`muto-trust-lab`) |
| `board` | `muto-home-board` | "Recommended by leading scientists" |
| `survey` | `muto-survey` | Customer survey stats |
| `midlife` | `muto-chapter` | Built for midlife table |
| `library` | `muto-ingredient-library-v3` | 19 ingredients with filters |
| `standards` | `muto-crea-standards` | Six standards cards |
| `compare` | `muto-chapter` | "Nine products. Two capsules." |
| `timeline` | `muto-expect` | What to expect, day 1 to day 90 |
| `quotes`, `reviews` | `muto-loved`, `custom-reviews` | Video quotes, reviews widget |
| `founder`, `faq` | `muto-crea-founder`, `muto-crea-faq` | Founder, FAQs |
| `tests`, `easy_read`, `bands` | `muto-test-results`, custom-liquid | Test results panel, helpers |

Current top-of-page copy:

- H1: `NAD⁺ Cellular Complex` (rendered in caps)
- Bold line: "One simple daily routine. For people who've noticed the slowdown and want their edge back."
- Paragraph: "Get your energy and recovery back, with nine supplements in one jar. Every batch independently tested, and Informed Sport certified. 19 ingredients, every dose on the label: antioxidants, polyphenols, active B vitamins, minerals and NR to raise NAD⁺."

The bold line and paragraph live in `snippets/muto-bf-buybox-copy.liquid`, line 21, not in the template.

### Where the v2 styling lives

All v2-only CSS is in `head_styles` → `custom_liquid`, as a series of appended `<style>` blocks. Later blocks override earlier ones, and several rules use stacked selectors (for example `#MainContent#MainContent#MainContent`) to beat older rules in shared snippets. It works, but it is layered. Worth consolidating into one stylesheet asset after launch; not needed for launch.

What those blocks do:

- Sticky bar button in brand lime `#C9FFB7` with ink text (older rules set `#1e8f4e`).
- "90-day money-back guarantee" line inside the Add to cart button, via `.btn-label-wrapper::after`. The three trust pills (`ul.mpr`) are hidden.
- Welcome kit gifts on one row of five.
- On screens under 990px, the test results link, nutrition label link and Informed Sport card sit below Add to cart, centred (`order:3`).
- "As seen in" logos on centred rows.
- One heading colour (`#242223`) and one eyebrow style across sections; FAQ heading uppercase.
- Subhead sizes: under 750px the paragraph is 14px and the bold line 16px; rating line left-aligned.
- Benefit card photos carry a CSS brand grade (filter plus two blended overlays).

## 7. Changes to shared files that affect other pages

| File | Change | Reach |
|---|---|---|
| `assets/muto-bf-sticky.js` | Sticky bar no longer repeats the price when the second part starts with it | Every page using this sticky bar |
| `snippets/muto-bf-kit-grid.liquid` | Prize-draw tile never goes full width (`is-wide` always off) | Every buy box with the kit grid |
| `sections/footer.liquid` | Link text "Garmin Watch Giveaway" is output as "Apple Watch Giveaway" via a `replace` filter | Site-wide footer |
| `snippets/muto-bf-buybox-copy.liquid` | New subhead in the `muto-nad-bf-offer` branch | v2 and the older `muto-nad-bf-offer` template |
| `sections/muto-benefit-cards.liquid` | Script so the "View ingredients" button scrolls to the matching section | Anywhere the section is used |
| `snippets/muto-bf-jobs.liquid` | Dark "perfect routine" band skipped on v2 only | v2 |
| `snippets/muto-bf-compare-main.liquid` | Heading now "Nine products. Two capsules." | Pages using this compare block |

### Cart drawer (`snippets/cart-drawer.liquid`)

The cart drawer is shared by every page, so these changes apply site-wide once the theme is published. They are design and display only; no prices, quantities or cart logic were changed.

- **Restyle to match the PDP.** A `<style>` block appended at the end of the snippet: lime `#C9FFB7` checkout button with ink text, ink prices (were dark green), cyan "Your savings" pill, mono labels, and the duplicate crossed-out price hidden (`.mc-cart-pricex__was`). Selectors use `html:not(#_):not(#_):not(#_) cart-drawer …` to outrank the older rules in the same file.
- **Banner under the header** (`.mc-cart-banner`): now a lime strip, not a black box. Its text is built in Liquid just above the `<p class="mc-cart-banner">` element:
  - `mc_bn_pct` is the saving as a whole percentage, rounded down. It uses the same sums as the totals block further down (what the paid lines would cost, less `cart.total_price`).
  - `mc_bn_n` is the number of deliveries the intro price runs for. It is read from the first price step of the item's selling plan (`selling_plan.price_adjustments | first`, `order_count`), and only when the plan name contains `1-month`.
  - Output: "Save {pct}% for {n} months + welcome kit included". Without an intro step it is "Save {pct}% + welcome kit included". With no saving it is "Welcome kit included".
- **State today:** the 1-month plan is a flat £60 against £70, so the banner reads "Save 14% + welcome kit included".
- **Untested path:** the "for {n} months" branch cannot be exercised until a plan with an introductory price exists. Test it as soon as the Skio plan in section 5 is created; the expected result is "Save 35% for 3 months + welcome kit included".
- **Still to do once the plan exists:** the line under the product name ("Then £60 every month") and the savings row assume one flat price. They should be reworded to mirror the PDP ("£45 a month for your first 3 months, then £60 a month").

Site-wide copy changes across templates and snippets:

- Welcome kit value £72 → **£62**.
- "five supplements" → **nine products** / **nine supplements in one jar**, including the home page hero and the "Replaces 9 supplements in one" card. Lines describing the customer's own habits ("Five supplements. No idea which one's working.", "The five supplements Dr Ash Kapoor recommends", the quote "Replaced five bottles") were left as five on purpose.
- Clinical trial date December 2026 → **January 2027**.
- Giveaway prize Garmin watch → **Apple Watch**, including prize images.

Left alone on purpose: lists of wearables that mention Garmin, a customer review mentioning Garmin, the product handle `chance-to-win-garmin-watch`, and a race date in `page.advertorial-october.json`.

## 8. Dependencies outside the theme

**Shopify Files** (already uploaded, referenced by the theme; they are store-level, so they survive a theme publish):

- 19 ingredient images, `muto-ing-blue2-<slug>.jpg`
- 3 lab photos: `muto-lab-day-pipette-jar.jpg`, `muto-lab-day-bench.jpg`, `muto-lab-day-analyser.jpg`
- 5 benefit card photos (`DTS_*.jpg`), supplied by the owner
- `gift-sq-apple-watch.jpg`

**Live store records that still say Garmin** (not changed; they update the live site immediately, so they need the owner's sign-off):

- Page `/pages/better-baseline-giveaway`: title "Garmin Watch Giveaway Terms & Conditions"; the prize clause promises a Garmin watch up to £200; the disclaimer names Garmin Ltd. Needs the new prize terms from the owner.
- Menu "Footer Company Menu": item titled "Garmin Watch Giveaway". Once renamed, the `replace` filter in `footer.liquid` can be removed.

## 9. QA before and after go-live

- Add to cart from the main button and the sticky bar, on phone and desktop; the right plan lands in the cart at the right price.
- Plan price matches in buy box, sticky bar, top bar and cart drawer.
- Cart drawer: lime banner shows the right saving for a 1-month subscription, a 3-month subscription and a one-time purchase; checkout button, prices and savings pill match the PDP styling. Open it from a page other than the PDP as well.
- The 1-month plan bills every 4 weeks, while the PDP and cart say "a month". Confirm which is intended.
- Welcome kit shows five gifts on one row; tapping a tile opens its detail panel.
- "View test results" and "View third-party testing results" open the results panel.
- "View ingredients" scrolls to the ingredients section; the Immunity filter shows six ingredients.
- Reviews widget loads and is styled (it rendered unstyled in a headless test; likely the widget not loading there).
- Section nav pills scroll to the right sections.
- `/products/muto-nad-cellular-complex-2` shows today's main PDP design after the swap.
- Old `?view=` links and any ads pointing at either URL still land somewhere sensible.

## 10. Open items for the owner

1. **Skio plan** £45 × 3 then £60 (blocker, section 5).
2. **Health-claim wording.** "Get your energy and recovery back", "NR to raise NAD⁺" and "Recommended by leading scientists" over named doctors are stronger than authorised claim wording. Needs sign-off from whoever approves claims.
3. **First carousel image** still reads "23% off for life / £72 of welcome gifts". Needs a new image file.
4. **Guarantee qualifier.** The button line says "90-day money-back guarantee" without "subscriptions"; the qualifier is only in the What to expect footnote.
5. **"Seven scientists"** is stated in two places; six board members are shown.
6. **Giveaway terms page and footer menu item** (section 8).
7. **Older pages still on the previous offer** (£50 / 29%), including the home page bar.
8. **Research page** blue line on click (section 4).

## Appendix: files that differ from live

### New in draft (16) — the three press files are excluded from this handover

```
assets/muto-research.css
sections/muto-blog-carousel.liquid
sections/muto-press-kit.liquid            EXCLUDE (press page)
sections/muto-press.liquid                EXCLUDE (press page)
sections/muto-research-ask.liquid
sections/muto-research-cards.liquid
sections/muto-research-cert.liquid
sections/muto-research-intro.liquid
sections/muto-research-studies.liquid
sections/muto-research-tests.liquid
snippets/muto-chat-bank.liquid
snippets/muto-trust-lab.liquid
templates/page.press.json                 EXCLUDE (press page)
templates/page.research.json
templates/product.muto-nad-bf-offer-v2.json
templates/product.muto-nad-bf-offer.json
```

### Modified (70)

```
assets/custom.css
assets/muto-bf-sticky.js
sections/faq-schema.liquid
sections/footer.liquid
sections/header-group.json
sections/muto-about-research.liquid
sections/muto-benefit-cards.liquid
sections/muto-bf-head.liquid
sections/muto-bf-offer.liquid
sections/muto-bf-style-v3.liquid
sections/muto-bf-style.liquid
sections/muto-bf-topbar.liquid
sections/muto-ingredient-library-v3.liquid
sections/muto-ingredient-library.liquid
sections/muto-menu.liquid
sections/muto-pdp-v2-buy.liquid
sections/muto-survey.liquid
snippets/cart-drawer.liquid
snippets/muto-bf-ag1-plans.liquid
snippets/muto-bf-bar.liquid
snippets/muto-bf-buybox-copy.liquid
snippets/muto-bf-compare-main.liquid
snippets/muto-bf-compare-v3.liquid
snippets/muto-bf-compare.liquid
snippets/muto-bf-jobs.liquid
snippets/muto-bf-kit-grid.liquid
snippets/muto-bf-mars.liquid
snippets/muto-buy-extras.liquid
snippets/muto-offer.liquid
snippets/muto-rating.liquid
templates/index.json
templates/page.about-muto.json
templates/page.about-us.json
templates/page.advertorial-borrowed.json
templates/page.advertorial-budget.json
templates/page.advertorial-hrv.json
templates/page.advertorial-october.json
templates/page.advertorial-ring-2.json
templates/page.advertorial-truth.json
templates/page.borrowed-energy.json
templates/page.faq-new.json
templates/page.ingredients.json
templates/page.lp-energy-35-feel.json
templates/page.lp-energy-35.json
templates/page.lp-hp-energy.json
templates/page.lp-hp-recovery.json
templates/page.lp-hp-stress.json
templates/page.lp-mp1.json
templates/page.lp-mp2.json
templates/page.lp-mp3.json
templates/page.lp-mp4.json
templates/page.lp-mp5.json
templates/page.lp-stack.json
templates/page.recovery.json
templates/page.science-simple.json
templates/page.standards.json
templates/page.zz-sci-restore.json
templates/product.give-away.json
templates/product.json
templates/product.muto-bottle.json
templates/product.muto-creatine.json
templates/product.muto-jar.json
templates/product.muto-nad-bf-lp-over-35.json
templates/product.muto-nad-bf-lsttesta.json
templates/product.muto-nad-bf-lsttestb.json
templates/product.muto-nad-bf-premium-2.json
templates/product.muto-nad-bf-premium.json
templates/product.muto-nad-bf-v3.json
templates/product.muto-nad-bf.json
templates/product.muto-socks.json
```

Some of the modified JSON templates differ from live only in formatting: the Garmin replacement re-serialised every template that mentioned Garmin, including those where only a wearables list matched and no text changed.
