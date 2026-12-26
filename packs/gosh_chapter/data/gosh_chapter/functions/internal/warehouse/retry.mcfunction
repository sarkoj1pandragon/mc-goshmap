# 只恢复已经存档的状态，丢弃上次访问的警报和倒计时。
execute if data storage gosh_chapter:state run.facts.card_eligible run data modify storage gosh_chapter:work target.facts.card_eligible set from storage gosh_chapter:state run.facts.card_eligible
execute if data storage gosh_chapter:state run.facts.card_verified run data modify storage gosh_chapter:work target.facts.card_verified set from storage gosh_chapter:state run.facts.card_verified
execute if data storage gosh_chapter:state run.facts.card_source run data modify storage gosh_chapter:work target.facts.card_source set from storage gosh_chapter:state run.facts.card_source
execute if data storage gosh_chapter:state run.facts.escaped run data modify storage gosh_chapter:work target.facts.escaped set from storage gosh_chapter:state run.facts.escaped
execute if data storage gosh_chapter:state run.facts.passage_open run data modify storage gosh_chapter:work target.facts.passage_open set from storage gosh_chapter:state run.facts.passage_open
execute if data storage gosh_chapter:state run.facts.warehouse_test run data modify storage gosh_chapter:work target.facts.warehouse_test set from storage gosh_chapter:state run.facts.warehouse_test
execute if data storage gosh_chapter:work jump{stage:30} run return 0
execute if data storage gosh_chapter:work jump{stage:40} if data storage gosh_chapter:state run.facts.bleach_start run data modify storage gosh_chapter:work target.facts.bleach_start set from storage gosh_chapter:state run.facts.bleach_start
execute if data storage gosh_chapter:state run.facts.power_cut run data modify storage gosh_chapter:work target.facts.power_cut set from storage gosh_chapter:state run.facts.power_cut
data modify storage gosh_chapter:work target.facts.warehouse set value {}
execute if data storage gosh_chapter:state run.facts.warehouse.used run data modify storage gosh_chapter:work target.facts.warehouse.used set from storage gosh_chapter:state run.facts.warehouse.used
execute if data storage gosh_chapter:state run.facts.warehouse.west run data modify storage gosh_chapter:work target.facts.warehouse.west set from storage gosh_chapter:state run.facts.warehouse.west
execute if data storage gosh_chapter:state run.facts.warehouse.front run data modify storage gosh_chapter:work target.facts.warehouse.front set from storage gosh_chapter:state run.facts.warehouse.front
execute if data storage gosh_chapter:state run.facts.warehouse.entry run data modify storage gosh_chapter:work target.facts.warehouse.entry set from storage gosh_chapter:state run.facts.warehouse.entry
execute if data storage gosh_chapter:work jump{stage:50} if data storage gosh_chapter:state run.facts{ledger_verified:1b} run data modify storage gosh_chapter:work target.facts.ledger_verified set value 1b
execute if data storage gosh_chapter:work target.facts{ledger_verified:1b} run data modify storage gosh_chapter:work target.facts.warehouse merge value {breached:1b,butcher_dead:1b}
