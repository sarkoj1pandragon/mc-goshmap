# 只接受当前局和当前访问号、对应检查点、在场玩家发出的请求。
execute unless data storage gosh_chapter:work action.visit run return 0
execute store success score #diff gosh.ch.tmp run data modify storage gosh_chapter:work action.visit set from storage gosh_chapter:state run.visits.s2.op
execute if score #diff gosh.ch.tmp matches 1 run return 0
execute unless data storage gosh_chapter:work action.run_id run return 0
execute store success score #diff gosh.ch.tmp run data modify storage gosh_chapter:work action.run_id set from storage gosh_chapter:state run.id
execute if score #diff gosh.ch.tmp matches 1 run return 0
execute if data storage gosh_chapter:state run{chapter_stage:30,checkpoint:30,safe:0b,spawn:{zone:"2a"}} if data storage gosh_chapter:work action{event:"power"} positioned 366.22 0.65 -1.5 if entity @s[distance=..5] at @s run function gosh_chapter:internal/warehouse/power
execute if data storage gosh_chapter:state run{chapter_stage:30,checkpoint:30,safe:0b,spawn:{zone:"2a"}} if data storage gosh_chapter:work action{event:"west"} positioned 371.5 0.75 -23.5 if entity @s[distance=..5] at @s run function gosh_chapter:internal/warehouse/west
execute if data storage gosh_chapter:state run{chapter_stage:30,checkpoint:30,safe:0b,spawn:{zone:"2a"}} if data storage gosh_chapter:work action{event:"front"} positioned 393.5 0.75 -18.45 if entity @s[distance=..5] at @s run function gosh_chapter:internal/warehouse/front
execute if data storage gosh_chapter:state run{chapter_stage:40,checkpoint:40,spawn:{zone:"2b"}} if data storage gosh_chapter:work action{event:"plant"} positioned 400.5 0.6 -86.5 if entity @s[distance=..5] at @s run function gosh_chapter:internal/warehouse/plant
execute if data storage gosh_chapter:state run{chapter_stage:40,checkpoint:40,spawn:{zone:"2b"}} if data storage gosh_chapter:work action{event:"ledger"} positioned 400.5 1 -100.5 if entity @s[distance=..5] at @s run function gosh_chapter:internal/warehouse/ledger
execute if data storage gosh_chapter:state run{chapter_stage:50,checkpoint:50} if data storage gosh_chapter:work action{event:"evac"} positioned 402.4 0.55 -123.5 if entity @s[distance=..5] at @s run function gosh_chapter:internal/warehouse/evac
