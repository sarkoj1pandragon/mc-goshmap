execute if data storage gosh_chapter:state run.facts.warehouse{used:1b} run return 0
data modify storage gosh_chapter:work command set value "cut"
function gosh_chapter:internal/warehouse/apply
execute unless data storage gosh_chapter:work applied{ok:1b} run return 0
data modify storage gosh_chapter:state run.facts.power_cut set value 1b
data modify storage gosh_chapter:state run.facts.warehouse.used set value 1b
execute unless data storage gosh_chapter:state run.facts.warehouse{sparky_dead:1b} run data modify storage gosh_chapter:state run.facts.warehouse.reset set value 400
function gosh_chapter:internal/warehouse/grid
playsound minecraft:block.lever.click block @s 365 1 -2 0.6 0.65
tellraw @s {"text":"已断电。主仓警报失效，守卫视距缩短。外围仍会报警，开正门也会触发。","color":"aqua"}
execute if data storage gosh_chapter:state run.facts.warehouse.reset run tellraw @s {"text":"电工正尝试复电。20 秒内阻止他，或趁机进仓。","color":"yellow"}
data modify storage gosh_protocol:call result set value {ok:1b}
