execute unless data storage gosh_safehouse:runtime briefing run function gosh_safehouse:internal/briefing_data
data modify block ~0 ~0 ~-5 Book set from storage gosh_safehouse:runtime briefing
data merge block ~2 ~0 ~-5 {Lock:"gosh_decor_locked"}
data merge block ~-6 ~0 ~-1 {Lock:"gosh_decor_locked"}
data merge block ~3 ~0 ~1 {Lock:"gosh_decor_locked"}
data merge block ~4 ~0 ~1 {Lock:"gosh_decor_locked"}
