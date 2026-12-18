# Builds templates/product.muto-nad-clinical.json from the live offer template's own content.
# Run in the theme:  sed '/^\/\*/,/\*\//d' templates/product.muto-nad-bf-offer-v2.json | jq -f build.jq > templates/product.muto-nad-clinical.json
def blist($sec): [ $sec.block_order[] as $k | $sec.blocks[$k] + {key: $k} ];
def img($s): if ($s.image // "") != "" then $s.image else null end;
def lowcap: ascii_downcase | (.[0:1] | ascii_upcase) + .[1:];
def keyed($prefix): to_entries | map({key: ($prefix + (.key|tostring)), value: .value}) | from_entries;

.sections as $S
| ($S.buy) as $B
| (blist($B)) as $bb
| ($bb | map(select(.type == "plan"))) as $plans
| ($bb | map(select(.type == "gift"))) as $gifts
| ($bb | map(select(.type == "month"))) as $months
| ($bb | map(select(.type == "point")) | .[0:4]) as $jobs
| (["fold_benefits","fold3","fold1","fold4","fold6","fold7"] | map(. as $k | $B.blocks[$k] | select(. != null))) as $folds

# ---------- buy blocks ----------
| ([
    {type:"slide", settings:{image:"shopify://shop_images/Frame_2147230135.png", image_alt:"The MUTO NAD+ Cellular Complex jar, pouch, sachets and bottle"}},
    {type:"slide", settings:{image:"shopify://shop_images/V5-02_Ingredients_what_goes_in.png", image_alt:"What goes into NAD+ Cellular Complex, ingredient by ingredient"}},
    {type:"slide", settings:{image:"shopify://shop_images/V5-08_Energy_stat_92.png", image_alt:"92% of customers surveyed reported more energy"}},
    {type:"slide", settings:{image:"shopify://shop_images/V5-05_Independently_tested.png", image_alt:"Every batch independently tested"}},
    {type:"slide", settings:{image:"shopify://shop_images/V5-07_How_to_take.png", image_alt:"How to take it: two capsules with breakfast"}},
    {type:"slide", settings:{image:"shopify://shop_images/V5-11_Timeline_what_s_happening_inside.png", image_alt:"What happens inside over 90 days"}}
  ] | keyed("s")) as $slides
| ($jobs | map({type:"outcome", settings:{label:.settings.label, text:.settings.title}}) | keyed("o")) as $outs
| ([
    {type:"plan", settings:{name:$plans[0].settings.name, note:$plans[0].settings.note, save:"", days:30, price:$plans[0].settings.price, was:$plans[0].settings.was, per_day:"", detail:$plans[0].settings.detail}},
    {type:"plan", settings:{name:$plans[1].settings.name, note:"£99 for 90 days, then £125 for the next 3 months, then £150 every 3 months.", save:$plans[1].settings.save, days:90, price:$plans[1].settings.price, was:$plans[1].settings.was, per_day:"£1.10 a day", detail:($plans[1].settings.detail | gsub(" \\[CHECK:[^\\]]*\\]"; ""))}}
  ] | keyed("p")) as $planb
| ($gifts | map({type:"gift", settings:{name:(.settings.row_label // .settings.name), note:(.settings.row_note // ""), value:.settings.value, image:img(.settings), image_url:(.settings.image_fallback // ""), plans:(.settings.plans // "")}} | .settings |= with_entries(select(.value != null)))) as $g0
| ($g0 | keyed("k")) as $giftb
| ($months | map({type:"later", settings:{box:.settings.label, name:.settings.text, value:.settings.value, image:img(.settings), image_url:(.settings.image_fallback // ""), plans:(.settings.plans // "")}} | .settings |= with_entries(select(.value != null))) | keyed("m")) as $laterb
| ($folds | map({type:"fold", settings:{title:.settings.title, text:.settings.text}}) | keyed("f")) as $foldb
| ($slides + $outs + $planb + $giftb + $laterb + $foldb) as $buyblocks

# ---------- evidence ----------
| ($S.survey) as $SV
| ($S.midlife | blist(.) | .[0].settings) as $ML
| ($ML.rows | split("\n")) as $mlrows
| ({
    type:"muto-clin-evidence",
    settings:{
      anchor:"evidence", field:true,
      heading:"What people noticed,\nand the science behind it.",
      lede:$SV.settings.lede,
      results_label:"Customer survey · 87 people aged 30 to 50",
      study_label:"Published study · NR",
      study_value:$SV.settings.extra_value,
      study_text:$SV.settings.extra_text,
      study_source:$SV.settings.extra_source,
      foot:$SV.settings.foot,
      table_title:"Built for the biology of midlife",
      col_1:($mlrows[0] | split(" | ")[0]),
      col_2:($mlrows[0] | split(" | ")[1]),
      table_note:$ML.note
    },
    blocks:(
      (blist($SV) | map({type:"result", settings:{label:.settings.label, value:.settings.value, text:.settings.detail}}) | keyed("r"))
      + ($mlrows[1:] | map(select(length > 0) | split(" | ") | {type:"row", settings:{left:.[0], right:.[1]}}) | keyed("t"))
    )
  }) as $evidence

# ---------- formula ----------
| ($S.tests) as $T
| (blist($T)) as $tb
| ({
    type:"muto-clin-formula",
    settings:{
      anchor:"library",
      heading:"19 ingredients.\nEvery dose on the label.",
      lede:"No proprietary blends. Each ingredient at the amount that goes into every two-capsule serving, heaviest first.",
      image:"shopify://shop_images/muto-botanical-nr-mushrooms.jpg",
      aside:"<p><strong>Replaces nine products.</strong> NR, CoQ10, a methylated B complex, vitamins D3 and K2, zinc and copper, trans-resveratrol, grape seed extract, PQQ and TMG, in two capsules a day.</p>",
      groups:$T.settings.group_order,
      per_label:"Per 2 capsules",
      foot:$T.settings.capsule
    },
    blocks:($tb | map(select(.type == "item") | {type:"item", settings:{group:.settings.group, name:.settings.name, form:.settings.form, amount:.settings.amount}}) | keyed("i"))
  }) as $formula

# ---------- protocol ----------
| ($S.timeline) as $TL
| ({
    type:"muto-clin-protocol",
    settings:{anchor:"what-to-expect", dark:true, heading:$TL.settings.heading, lede:$TL.settings.lede, check_label:"What to check", foot:$TL.settings.foot},
    blocks:(blist($TL) | map({type:"step", settings:{
      when:(if (.settings.label // "") != "" then .settings.label else ("Day " + (.settings.day|tostring)) end),
      title:.settings.title, text:.settings.text, check:.settings.proof}}) | keyed("st"))
  }) as $protocol

# ---------- testing ----------
| ($S.standards) as $ST
| ({
    type:"muto-clin-testing",
    settings:{
      anchor:"standards", field:true,
      heading:$ST.settings.heading,
      lede:$ST.settings.lede,
      results_title:$T.settings.heading,
      results_sub:("Batches " + $T.settings.batch + " · " + $T.settings.issued),
      test_groups:"Heavy metals|Microbes",
      big_value:$T.settings.stat_value,
      big_label:$T.settings.stat_label,
      certs_title:$T.settings.doc_label,
      note:$T.settings.note
    },
    blocks:(
      (blist($ST) | map({type:"standard", settings:{mark:.settings.stat, title:.settings.title, text:.settings.text}}) | keyed("sd"))
      + ($tb | map(select(.type == "test") | {type:"test", settings:{group:.settings.group, name:.settings.name, spec:.settings.spec, result:.settings.result}}) | keyed("ts"))
      + ($tb | map(select(.type == "cert") | {type:"cert", settings:{lab:.settings.lab, scope:.settings.scope, number:.settings.number, date:.settings.date}}) | keyed("c"))
    )
  }) as $testing

# ---------- people ----------
| ($S.board) as $BD
| ($S.founder) as $FD
| ({
    type:"muto-clin-people",
    settings:{
      anchor:"scientific-board",
      heading:"Formulated by a cell biologist.\nReviewed by scientists.",
      lede:$BD.settings.note,
      image:$FD.settings.image, image_alt:$FD.settings.image_alt,
      quote:$FD.settings.quote, quote_by:$FD.settings.quote_by, text:$FD.settings.text,
      link_label:$FD.settings.link_label, link:$FD.settings.link
    },
    blocks:(
      (blist($BD) | map({type:"person", settings:{image:.settings.image, name:.settings.name, role:(.settings.role | lowcap)}}) | keyed("pp"))
      + (blist($FD) | map({type:"fact", settings:{label:.settings.label, value:.settings.value}}) | keyed("fa"))
    )
  }) as $people

# ---------- quotes ----------
| ($S.quotes) as $Q
| ({
    type:"muto-clin-voices",
    settings:{anchor:"results", field:true, heading:$Q.settings.heading, rating:$Q.settings.rating, link_label:$Q.settings.link_label, link:"#ReviewsWidget"},
    blocks:(blist($Q) | map(select(.type == "quote")) | .[0:6] | map({type:"quote", settings:{quote:.settings.quote, name:.settings.name, detail:"Verified customer"}}) | keyed("q"))
  }) as $voices

# ---------- FAQ ----------
| ({
    type:"muto-clin-faq",
    settings:{anchor:"faq", heading:$S.faq.settings.heading, text:"<p>Anything else? Email <a href=\"mailto:hello@mutolongevity.com\">hello@mutolongevity.com</a>.</p>", schema_on:true},
    blocks:(blist($S.faq) | map({type:"q", settings:{title:.settings.title, text:.settings.text}}) | keyed("q"))
  }) as $faq

| ($buyblocks | keys_unsorted) as $buyorder
| {
    sections: {
      buy: {
        type:"muto-clin-buy",
        settings:{
          rating_text:$B.settings.rating_score, rating_link:"#ReviewsWidget",
          heading:$B.settings.heading,
          spec:"60 vegan capsules · 30 days · Two a day with breakfast",
          claim:"<p><strong>One simple daily routine for people who’ve noticed the slowdown and want their edge back.</strong></p><p>Nine supplements in one jar. 19 ingredients, every dose on the label. Every batch independently tested and Informed Sport certified.</p>",
          gallery_label:"Product images",
          plans_label:"Choose your plan", lead_plan:2, per_day_suffix:"a day", was_label:"Usually",
          preview_note:"This plan isn’t available to order yet.",
          kit_title:"Included with your first box", later_title:"Thank-you gifts in later boxes",
          cta_label:"Add to cart",
          once_label:"Or buy once for [price], no subscription",
          assure_1:"90-day money-back guarantee", assure_2:"Free next-day UK delivery", assure_3:"Skip, pause or cancel online",
          show_payment:true, sticky:true
        },
        blocks:$buyblocks,
        block_order:$buyorder
      },
      evidence: ($evidence + {block_order: ($evidence.blocks | keys_unsorted)}),
      formula: ($formula + {block_order: ($formula.blocks | keys_unsorted)}),
      protocol: ($protocol + {block_order: ($protocol.blocks | keys_unsorted)}),
      testing: ($testing + {block_order: ($testing.blocks | keys_unsorted)}),
      people: ($people + {block_order: ($people.blocks | keys_unsorted)}),
      voices: ($voices + {block_order: ($voices.blocks | keys_unsorted)}),
      reviews: $S.reviews,
      faq: ($faq + {block_order: ($faq.blocks | keys_unsorted)})
    },
    order: ["buy","evidence","formula","protocol","testing","people","voices","reviews","faq"]
  }
