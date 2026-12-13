execute unless data storage gosh_loadout:runtime {info:{state:"active"}} run return 0
execute unless data storage gosh_loadout:runtime dbg_tab run data modify storage gosh_loadout:runtime dbg_tab set from storage gosh_loadout:state tier
execute if data storage gosh_loadout:runtime {dbg_tab:1} run function gosh_loadout:internal/ammo/reset_t1
execute if data storage gosh_loadout:runtime {dbg_tab:2} run function gosh_loadout:internal/ammo/reset_t2
execute if data storage gosh_loadout:runtime {dbg_tab:3} run function gosh_loadout:internal/ammo/reset_t3
tellraw @s [{"text":"[GOSH 整备调试] ","color":"gold"},{"text":"已将当前编辑档位的备弹额度恢复为默认值。","color":"green"}]
function gosh_loadout:internal/debug_ammo/panel
