---
title: "MUTO: press logos on iPhone + £99 offer savings in the cart"
subtitle: "18 December 2026"
---

Two fixes. **Both are already built and saved on the theme "Clone Of Live | Press bg mobile + cart 99 offer [18-12]" (ID 207097069915)**, a copy of the live theme made on 18 Dec. Nothing is live yet.

# Preview

- Product page: <https://muto.co/products/muto-nad-cellular-complex?preview_theme_id=207097069915>
- Homepage: <https://muto.co/?preview_theme_id=207097069915>

# Option A: publish the copy (quickest)

If nobody has changed the live theme since the copy was made on 18 Dec, publish theme 207097069915. Done.

**If live has changed since**, publishing the copy would undo those changes. Use option B instead.

# Option B: apply the changes to live by hand

## 1. "As seen in" logos (Customize, no code)

**The problem:** on iPhone, a faint off-white box shows behind each logo. The logo files had white backgrounds and iPhone Safari doesn't fully blend them into the page.

**The fix:** transparent-background versions of the three logos. They are **already in Shopify Files**, and also in this folder:

- `press-elysium-transparent.png`
- `press-mens-fitness-transparent.png`
- `press-womens-fitness-transparent.png`

In Customize, open the **"Clinical reviews + press"** section on each of these 3 templates:

- Homepage (`index`)
- `product.muto-nad-bf-offer-v2` (the main NAD+ product page)
- `product.muto-nad-clinical`

In each, change the 3 **Press logo** blocks:

| Block | Logo: pick from Files | Crop | Height |
|---|---|---|---|
| Elysium | `press-elysium-transparent.png` | **clear it** (was `400,240,1110,480`) | 48, unchanged |
| Men's Fitness | `press-mens-fitness-transparent.png` | empty, unchanged | 24, unchanged |
| Women's Fitness | `press-womens-fitness-transparent.png` | empty, unchanged | 24, unchanged |

**Clear the Elysium crop**: the new file is already cropped. Leave the old crop in and the logo will be cut wrong.

**Don't change the Press page** (`page.press.json`, the `muto-press` section). It isn't used by any page in the store.

## 2. Cart drawer: £99 offer shows £210 crossed out and the saving

**The problem:** with the £99 3-month plan in the cart, the drawer showed just £99, with no crossed-out price and no savings.

**Why:** the 90-day variants have no compare-at price; the £210 is only on the 3-MONTH SUBSCRIPTION selling plan. The drawer's totals only read the variant's compare-at price. Separately, an 8 Dec style hid the crossed-out price on each line.

**The fix:** `snippets/cart-drawer.liquid` only, 4 small edits. See `cart-drawer.patch.md` (copy the code from that file, not from the Word doc, where long lines wrap). They only affect lines on a 3-month plan; the 1-month plan and one-time purchase are unchanged.

# What it should look like (3-month plan in the cart)

- Top strip: "Save 53% + welcome kit included".
- Line: £99.00, with £210.00 crossed out under "every 3 months".
- Bottom: "Your savings −£111.00", and the subtotal shown as ~~£210.00~~ £99.00.

# Check after publishing

- [ ] On an iPhone, open the product page and homepage: no box behind the Elysium, Men's Fitness or Women's Fitness logos.
- [ ] The Elysium logo shows whole ("As featured in / Elysium / Lifestyle magazine"), not cut off.
- [ ] Add the £99 3-month plan: the drawer shows the £210 crossed out and "Your savings −£111.00".
- [ ] Add the 1-month plan: still ~~£70~~ £45, saving £25. One-time purchase: £70, no saving.
- [ ] The full `/cart` page is **not** part of this change: it still shows £99 only.
