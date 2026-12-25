# 只准备目标事实，不在传送和片区切换成功前发物品。Interact 按本次访问号签发。
execute if data storage gosh_chapter:work jump{stage:20} run data modify storage gosh_chapter:work target.facts set value {escaped:1b,passage_open:1b,card_eligible:1b}
execute if data storage gosh_chapter:work jump{stage:30} run data modify storage gosh_chapter:work target.facts set value {warehouse_test:1b,card_eligible:1b}
execute if data storage gosh_chapter:work jump{stage:40} run data modify storage gosh_chapter:work target.facts set value {warehouse_test:1b,card_eligible:1b,warehouse:{west:1b,entry:"west"}}
execute if data storage gosh_chapter:work jump{stage:50} run data modify storage gosh_chapter:work target.facts set value {warehouse_test:1b,ledger_verified:1b,warehouse:{west:1b,entry:"west",breached:1b,butcher_dead:1b}}
execute unless data storage gosh_chapter:work target.facts{card_eligible:1b} run return 0
data modify storage gosh_chapter:work target.facts.card_source set from storage gosh_chapter:work visit.op
data modify storage gosh_chapter:work target.facts.card_verified set value 1b
