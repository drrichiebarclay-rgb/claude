# Christmas sticky header and gallery image (18 Dec 2026)

Installed on the draft theme **Clone Of Live | Christmas Offer PDP [18-12]** (ID 207083766107) only. Not published.

- `snippets/muto-xmas-header.liquid` (this folder): a right-to-left ticker in the PDP's clinical style. It is rendered site-wide from `layout/theme.liquid`, straight after the skip link, except on `jurni-funnel` pages:
  `{%- unless template.suffix == 'jurni-funnel' -%}{%- render 'muto-xmas-header' -%}{%- endunless -%}`
- Gallery: `muto-pdp-v9-14b.png` ("NAD+ doesn't work alone") added as slide `s11b` in `templates/product.muto-nad-bf-offer-v2.json`, after the NAD+ graph (`s11`, muto-pdp-v9-14.jpg).

To check before publishing:
- "53% off" compares £99 with £210 (3 × £70, the one-off price). Against the £150 Quarterly plan, it is 34% off.
- "Recommended by six leading scientists": UK rules for supplements don't allow claims that cite recommendations from health professionals. Get this signed off.
- The welcome kit is £87 here and on the draft PDP. Older pages say £62 or £77.

## Also on the draft (18 Dec)

- Gallery re-ordered (17 images): offer → five benefits → reviews → welcome kit → who it's for → energy lifestyle → week 1–8 → NAD+ graph → "NAD+ doesn't work alone" → nine in one → 19 ingredients → vs multivitamin → founder → tested → by the numbers → lifestyle → creatine free.
- "Who it's for" image replaced with `muto-pdp-v9-who-b.jpg`.
- `snippets/muto-clin-delivery.liquid`, rendered in `sections/muto-clin-buy.liquid` under Add to cart: live countdown to the 9pm UK cut-off and the delivery day, with the Royal Mail Tracked 24 logo. Skips Sundays, 25–26 Dec and 1 Jan. It shows on every template that uses muto-clin-buy.
