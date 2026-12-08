---
title: "MUTO site: green top bar on every page"
subtitle: "8 December 2026"
---

The green scrolling bar at the top of the NAD+ product page now replaces the dark "3-Month Supply… Add to cart" bar on the home page and every other page. **The change is saved on the live theme but not published.** The only job left is to check it and publish.

# Where it is

- **Theme:** "Live | Press + Research + Offer PDP [08-12]" (ID 206287176027), the live theme. Saved as a theme version; visitors don't see it until the theme is published.
- **Files:** copies of the new snippet and the changed section are in GitHub at `handoff/topbar/` (repo drrichiebarclay-rgb/claude, branch `claude/hopeful-einstein-chwxcj`).

# What changed

Four files:

| File | Change |
|---|---|
| `snippets/muto-offer-topbar.liquid` | **New.** The green bar: a copy of the bar in `templates/product.muto-nad-bf-offer-v2.json` (section `bf_bar`), with its link pointed at the NAD+ product page. |
| `sections/muto-bf-head.liquid` | The home page branch and the "every other page" branch are now one branch that renders `muto-offer-topbar`. It no longer renders `muto-bf-home-claim` or `muto-bf-bar` there. |
| `templates/index.json` | Section `custom_liquid_nYMKd9` (the home page's own dark bar) is set to `disabled: true`. Its code is untouched. |
| `snippets/muto-offer-phase.liquid` | The Clarity `tap_announcement_bar` event now also fires for taps on `.mc-obar`. |

Nothing was deleted. `snippets/muto-bf-bar.liquid`, `snippets/muto-bf-home-claim.liquid` and `assets/muto-bf-bar.css` are still in the theme.

# What's different for visitors

- **Look:** every page shows the green bar with the five scrolling messages, fixed to the top of the screen, 44px high.
- **Tap:** on the home page and other pages, a tap opens the NAD+ product page. The dark bar added the 3-month plan to the cart and opened the side cart; **that one-tap add is gone from those pages.**
- **Product page:** unchanged. Its bar is still the one in the template, and a tap still scrolls to the plans.
- **Tracking:** taps on the green bar count as `tap_announcement_bar` in Clarity. This includes the product page's bar, which wasn't tracked before, so expect that event's numbers to rise.

# Not changed

- **Old Black Friday product templates** (suffix `muto-nad-bf`, without `-offer`): still show the dark bar. Only draft products use them.
- **Landing pages** (`page.lp-*`): they hide the whole header area, so they show no top bar, as before.
- **Password and gift card pages:** no bar, as before.

# Before you publish

**Publishing pushes everything saved on this theme, not just this bar.** About 90 other files have saved, unpublished changes (research, press and landing page templates, the cart drawer, `config/settings_data.json` and more). Those haven't been reviewed as part of this work. Check with Richie that they're all meant to go live.

# Check after publishing

- [ ] Home page, desktop and phone: green bar at the top, no dark bar, header sits below it.
- [ ] One page of each kind (Research, FAQ, a blog article, the creatine product page, the cart): green bar at the top, nothing hidden underneath it.
- [ ] Tap the bar on the home page: the NAD+ product page opens.
- [ ] NAD+ product page: one green bar only, and a tap scrolls to the plans.
- [ ] A landing page (e.g. `lp-mp1`): no top bar and no gap where one would be.
- [ ] With "reduce motion" on, the bar stays still and can be swiped sideways.

# Changing the wording later

The messages now live in two places: the `bf_bar` section of the offer product template, and `snippets/muto-offer-topbar.liquid`. **Edit both**, or the product page and the rest of the site will say different things. Today both say "£45 £70 a month for your first 3 months · Save 35%" and "Free welcome kit worth £62".

# To undo

1. In `sections/muto-bf-head.liquid`, restore the two old branches (home: `render 'muto-bf-home-claim'`; other pages: `muto-bf-bar.css` plus `render 'muto-bf-bar', product: all_products['muto-nad-cellular-complex']`).
2. In `templates/index.json`, remove `"disabled": true` from `custom_liquid_nYMKd9`.
