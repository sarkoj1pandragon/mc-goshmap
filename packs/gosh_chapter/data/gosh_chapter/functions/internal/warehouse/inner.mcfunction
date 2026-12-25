execute if score #scan gosh.ch.tmp matches 0 if data storage gosh_chapter:state run.facts{power_cut:1b} run function gosh_chapter:internal/warehouse/grid
execute if data storage gosh_chapter:state run.facts.warehouse.fuse run function gosh_chapter:internal/warehouse/fuse
execute if data storage gosh_chapter:state run.facts.warehouse.final_alarm run function gosh_chapter:internal/warehouse/force
