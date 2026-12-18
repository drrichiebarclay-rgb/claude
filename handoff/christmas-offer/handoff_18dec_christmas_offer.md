---
title: "MUTO Christmas offer: 3 months for £99, site-wide"
subtitle: "Dev handoff · 18 December 2026"
---

The Christmas offer is **3 months of NAD+ Cellular Complex for £99 (53% off £210), a free welcome kit worth £87, then £125, then £150.** The theme side is built and saved on the draft theme. What's missing is the **plan itself**. Until it exists, the Christmas card in the buy box shows as a preview ("This plan isn't available to order yet") and the site-wide sticky bar stays hidden.

So the work is in three parts:

1. **Shopify:** add the 90-Day variants to the main product.
2. **Skio:** create the 3-month plan from the BFCM one, with the journey (box swaps and price steps) and the gift schedule.
3. **Theme:** publish the draft theme (or copy its files), then test.

# Before you start

- **Draft theme (all theme work is here):** Clone Of Live | Christmas Offer PDP [18-12], ID **207083766107**. It has not been published.
- **Live theme now:** Live | Press + Research + Offer PDP [08-12], ID 206287176027.
- **Product:** NAD+ Cellular Complex, handle `muto-nad-cellular-complex` (ID 10950802375003), template `muto-nad-bf-offer-v2`.
- **BFCM source to copy:** Skio group **`bf-subscription-refills-3-month`** (selling plan 694836494683, "3-MONTH SUBSCRIPTION"), on the old BF products `muto-nad-cellular-complex-bf-old`, `-2-bf-old` and `-3-bf-old`.
- **Files:** this folder in GitHub (repo drrichiebarclay-rgb/claude, branch `claude/sweet-heisenberg-g719fp`, folder `handoff/christmas-offer/`), also in `MUTO_Christmas_Offer.zip`.

# How the site finds the plan (read this first)

Every surface reads the plan from the product. Nothing is hardcoded to a plan ID, so the plan has to be set up exactly like this:

- **Buy box (PDP and home page):** it walks the variants and takes one per distinct **Plans** option value: `One time purchase`, `30-Day Plan`, `90-Day Plan`. Card 1 is the 30-Day (monthly) plan and card 2 is the 90-Day (Christmas) plan. A card takes the **first selling plan allocated to the first variant** of that option value. If no plan is allocated, the card stays in preview.
- **Sticky bars (`muto-sbar`, `muto-sci-sticky`):** they match on the **selling plan name**. The 3-month plan's name must contain `3-month`, `3 month` or `quarter`. The monthly plan's name must contain `1-month`, `1 month` or `monthly`.

**So the 3-month selling plan must only be attached to the 90-Day variants.** If it's also on a 30-Day variant, the monthly card can pick it up and the wrong SKU ships.

# Step 1: add the 90-Day variants (Shopify admin)

The live product has only `One time purchase` and `30-Day Plan` / Month 1 to Month 7 And On. Add three variants under a new Plans value **`90-Day Plan`**. Put them **after** the 30-Day variants.

| Variant | SKU | Price | Compare-at | Inventory |
|---|---|---|---|---|
| 90-Day Plan / Month 1 | `NAD-3M-Month1` | £210 | £210 | Not tracked (like the 30-Day ones) |
| 90-Day Plan / Month 4 | `NAD-3M-Month4` | £210 | £210 | Not tracked |
| 90-Day Plan / Month 7 And On | `NAD-3M-Month7andOn` | £210 | £210 | Not tracked |

Use the same SKUs as BFCM so the warehouse already knows them. On the BF product, the compare-at was £70 on Month 4 and Month 7. That was wrong; use **£210 on all three**.

Shopify only allows Month values that already exist on the Month option ("Month 1" … "Month 7 And On"), so these slot in without any new option.

# Step 2: create the 3-month plan in Skio

**Duplicate** the BFCM 3-month group `bf-subscription-refills-3-month` and change:

| Setting | Value |
|---|---|
| Group name | `christmas-3-month` (or similar) |
| Selling plan name | **`3-Month Supply`**. It must contain "3-month" or "3 month" (see above) |
| Billing / delivery | Every 3 months |
| First order | **£99** |
| Orders 2 onwards | **£125** (Shopify pricing policy, after cycle 1) |
| Products | **NAD+ Cellular Complex: the three 90-Day variants only** |

Then **remove nothing** from the existing monthly group `new-offer2-1-month-plan` (selling plan 694907765083, £45 then £60 after cycle 3). It stays on the 30-Day variants only.

## The journey: box swaps and the £150 step

Shopify allows **two price steps** on a selling plan, so £99 → £125 is set on the plan and **£150 has to come from Skio**. Copy the BFCM journey:

| Order | Variant to ship | Price | Set by |
|---|---|---|---|
| 1 (today) | `NAD-3M-Month1` | **£99** | Selling plan |
| 2 (+3 months) | swap to `NAD-3M-Month4` | **£125** | Selling plan (after cycle 1) + Skio swap |
| 3 (+6 months) | swap to `NAD-3M-Month7andOn` | **£150** | Skio swap + Skio price change |
| 4 onwards | stays `NAD-3M-Month7andOn` | £150 | — |

The SKU swaps are what tell the warehouse which gifts to pack, so they must run **before** each renewal is charged and sent to the 3PL.

# Step 3: gift schedule (what the warehouse packs)

Each SKU has a pick list. Set these up in the 3PL (or as Skio gift rules, whichever BFCM used).

## 3-month plan

| Box | SKU | Customer pays | Gifts in the box |
|---|---|---|---|
| 1 | `NAD-3M-Month1` | £99 | **Welcome kit worth £87:** bottle (£15), creatine 250g (£30), socks (£12), travel vial (£10), Forever jar (£10), 12-week ebook (£10, digital). **Plus** Apple Watch prize draw entry |
| 2 | `NAD-3M-Month4` | £125 | Bottle, socks, creatine, £10 store credit |
| 3 | `NAD-3M-Month7andOn` | £150 | Creatine + a chat with an expert (worth £120) |
| 4+ | `NAD-3M-Month7andOn` | £150 | Creatine every box |

## Monthly plan (no change, for reference)

| Box | SKU | Gifts |
|---|---|---|
| 1 | `NAD-1M-Month1` | Socks, Forever jar, ebook (worth £32) |
| 3 | `NAD-1M-Month3` | Bottle, socks |
| 4 | `NAD-1M-Month4` | Creatine + £10 store credit |
| 6 | `NAD-1M-Month6` | Creatine + a chat with an expert |

**Check:** box 2 of the 3-month plan repeats the bottle, socks and creatine from the welcome kit. That's what the buy box shows now. Confirm with Richie that it's intended before the warehouse sets it up.

# Step 4: the theme

Everything below is saved on the draft theme **207083766107**. The simplest route is to **publish the draft** at launch. It's a clone of live from 18 December, so **check nobody has edited live since**. If they have, copy the files in the table instead (`shopify theme pull --theme 207083766107` gets them all).

| Where | What changed | Files |
|---|---|---|
| **Header, every page** | New Christmas ticker bar above the menu, scrolling right to left: "Christmas offer · 3 months for £99 · 53% off", "Free welcome kit worth £87", "90-day money-back guarantee", "Recommended by six leading scientists". "Shop now" on desktop. Sticks to the top. Skipped on Jurni funnel pages. | `snippets/muto-xmas-header.liquid` (new), `layout/theme.liquid` (one render line after the skip link) |
| **Header menu promo** | Already Christmas: "£99 for your first 3 months" | `sections/header-group.json` (no change needed) |
| **PDP buy box** | Christmas card (card 2, lead) is £99 for 3 months, with the gift list above. Goes live as soon as Step 2 is done. | `sections/muto-clin-buy.liquid`, `templates/product.muto-nad-bf-offer-v2.json` |
| **PDP and home: delivery line** | Under Add to cart: live countdown "Order within Xh YYm for delivery [day]", Royal Mail Tracked 24, **9pm UK cut-off**. Skips Sundays, 25–26 Dec and 1 Jan. | `snippets/muto-clin-delivery.liquid` (new), rendered in `sections/muto-clin-buy.liquid` |
| **PDP gallery** | Re-ordered for conversion. Added "NAD+ doesn't work alone" after the NAD graph. New "Who it's for" image. | `templates/product.muto-nad-bf-offer-v2.json` |
| **PDP sticky add to cart** | Follows the selected plan card. Nothing to change. | `sections/muto-clin-buy.liquid` (setting `sticky`) |
| **Home page** | Top banner CTA "Claim £99 for 3 months"; buy box is the same section as the PDP, so it gets the Christmas card and delivery line too. | `templates/index.json` |
| **Site-wide sticky add to cart** | Copy changed from £150 to: "3 months for £99 · Free welcome kit worth £87", "3-Month Supply (Save 53%)", "£1.10 a day · £99". Price on the button comes from the plan. Hidden until the 3-month plan exists. | `snippets/muto-sci-sticky.liquid`, `sections/muto-sbar.liquid` |
| **Science section plan card** | "SAVE 53%", "£1.10 a day", "£99 ~~£210~~" | `sections/muto-sci.liquid` |
| **Contact page** | Rebuilt in the clinical style: page head, contact lines on the left, form on the right (form first on mobile). Uses Shopify's contact form, so messages still go to the store email. | `sections/muto-contact.liquid` (new), `templates/page.contact.json` |
| **About page** | "Our mission" section hidden on mobile. Founder section: fixed stray "50% 0%" text on mobile. | `sections/muto-story.liquid`, `templates/page.about-us.json`, `sections/muto-clin-founder.liquid` |
| **Research page** | Removed the editor-only "Add the lead researcher…" reminder from study cards. | `sections/muto-research-studies.liquid` |

## Turning the ticker off after Christmas

In `snippets/muto-xmas-header.liquid` set `END` in the script to an ISO date (e.g. `'2027-01-06T00:00:00Z'`) and it hides itself, or delete the render line in `layout/theme.liquid`.

## Delivery line settings

In `snippets/muto-clin-delivery.liquid`: `CUTOFF = 21` (9pm UK time) and `NO_DELIVERY = ['12-25','12-26','01-01']`. Add Royal Mail's last posting dates there if needed.

## Old £150 / 29% copy still in the theme (not on the main pages)

These are defaults or old Black Friday files. They only show if a page uses them with empty settings. Update or ignore:

- `sections/muto-menu.liquid` defaults ("3 months for £150", "Save 29%") — the live header overrides them.
- `sections/muto-lst-kit.liquid` defaults ("Save 29%", "£150", "£1.67 a day").
- `sections/muto-bf-topbar.liquid`, `snippets/muto-bf-bar.liquid`, `snippets/muto-bf-mars.liquid`, `snippets/muto-bf-ag1-plans.liquid`, `snippets/muto-bf-buybox-copy.liquid`.
- Site-wide sticky, monthly option: "1-Month Supply (Save 14%) – £2.14 a day · £60". The monthly first order is £45, so check this line matches what the buy box says.
- Older pages still show the kit as £62 or £77. It's now **£87** (the value comes from `snippets/muto-offer.liquid`, key `kit3`).

# Step 5: test (on the draft theme preview, before publishing)

Preview: <https://muto.co/products/muto-nad-cellular-complex?preview_theme_id=207083766107>

- [ ] PDP: the Christmas card shows **£99** with no preview note, and is selected by default.
- [ ] Add the Christmas card to cart: the cart line is **NAD+ / 90-Day Plan / Month 1**, plan **3-Month Supply**, **£99**.
- [ ] Add the monthly card: the cart line is a **30-Day Plan** variant with the monthly plan (£45). Not the 3-month plan.
- [ ] Checkout shows "£99 today, then £125 every 3 months" (Skio wording).
- [ ] Place a test order and check, in Skio, that orders 2 and 3 are scheduled with the **Month 4** and **Month 7 And On** swaps and that order 3 is **£150**.
- [ ] Home page: the same as the first three checks, in the home buy box.
- [ ] Scroll any non-product page (e.g. /pages/about): the site-wide sticky appears with £99 and adds the 90-Day Month 1 variant.
- [ ] PDP sticky follows the card you pick.
- [ ] Ticker scrolls right to left on desktop and mobile, pauses on hover, doesn't scroll with "reduce motion" on.
- [ ] Delivery line: before 9pm shows tomorrow (or Monday after Saturday 9pm); after 9pm shows the day after. Check over 24–26 December.
- [ ] Contact form: send a test message and check it arrives in the store's email.
- [ ] About page on mobile: no "Our mission" section, no stray text under the founder photo.

# Flags for Richie (copy and claims)

- **"53% off"** is against £210 (three months at the £70 one-off price). Against the usual £150 3-month plan it's 34%. Keep the £210 reference visible where 53% is used.
- **"Recommended by six leading scientists"**: UK advertising rules (ASA/CAP) need the six to have actually recommended the product, with evidence on file. Make sure each advisor has agreed in writing.
- **Welcome kit £87**: the item prices add up to £87. Make sure those are the prices the items are, or have been, sold at.
- **Box 2 gifts** repeat the welcome kit (see Step 3).
