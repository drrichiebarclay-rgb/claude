# snippets/cart-drawer.liquid: 4 edits

Find each "Find" line (each appears once) and make the change shown.

## Edit 1: banner saving sum (about line 183)

Find:

```liquid
            assign mc_bn_cmp = item.variant.compare_at_price | default: 0 | times: item.quantity
```

Add directly underneath:

```liquid
            # (18 Dec) 3-month plan: its was-price (e.g. £210 for the £99 offer) is on the selling plan, not the variant
            assign mc_bn_spn3 = item.selling_plan_allocation.selling_plan.name | downcase
            if mc_bn_spn3 contains '3-month'
              assign mc_bn_spc = item.selling_plan_allocation.compare_at_price | default: 0 | times: item.quantity
              if mc_bn_spc > mc_bn_cmp
                assign mc_bn_cmp = mc_bn_spc
              endif
            endif
```

## Edit 2: line "was" price (about line 448)

Find:

```liquid
<p class="mc-cart-pricex"><span class="mc-cart-pricex__every">
```

Replace `<p class="mc-cart-pricex">` with:

```liquid
<p class="mc-cart-pricex{% if mc_t_months == 3 %} mc-cart-pricex--was{% endif %}">
```

## Edit 3: totals saving sum (about line 865)

Find:

```liquid
                assign mc_cmp = item.variant.compare_at_price | default: 0 | times: item.quantity
```

Add directly underneath:

```liquid
                # (18 Dec) 3-month plan: its was-price (e.g. £210 for the £99 offer) is on the selling plan, not the variant
                assign mc_spn3 = item.selling_plan_allocation.selling_plan.name | downcase
                if mc_spn3 contains '3-month'
                  assign mc_spc = item.selling_plan_allocation.compare_at_price | default: 0 | times: item.quantity
                  if mc_spc > mc_cmp
                    assign mc_cmp = mc_spc
                  endif
                endif
```

## Edit 4: un-hide the crossed-out price on 3-month lines (about line 1336)

Find:

```css
  html:not(#_):not(#_):not(#_) cart-drawer .mc-cart-pricex__was{display:none!important}
```

Add directly underneath:

```css
  html:not(#_):not(#_):not(#_) cart-drawer .mc-cart-pricex--was .mc-cart-pricex__was{display:inline!important}
```
