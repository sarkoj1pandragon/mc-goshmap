execute unless score @s gosh.ch.death = #book_death gosh.ch.tmp run data remove storage gosh_chapter:runtime book_checked
execute unless data storage gosh_chapter:runtime book_checked unless entity @s[nbt={Health:0f}] run function gosh_chapter:internal/book/issue
execute unless data storage gosh_chapter:state pending unless data storage gosh_chapter:state run{respawn:"safehouse"} if data storage gosh_chapter:state run{scene:"safehouse",chapter_stage:0} run function gosh_chapter:internal/scene/s0/respawn
execute unless data storage gosh_chapter:state pending unless data storage gosh_chapter:state run{respawn:"s1"} if data storage gosh_chapter:state run{scene:"s1"} run function gosh_chapter:internal/scene/s1/respawn
execute if entity @s[scores={gosh_restart=1..}] run function gosh_chapter:internal/book/click
execute if entity @s[scores={gosh_kills=1..}] run function gosh_chapter:internal/kills/show
execute if entity @s[scores={gosh_stats=1..}] run function gosh_chapter:internal/kills/show
