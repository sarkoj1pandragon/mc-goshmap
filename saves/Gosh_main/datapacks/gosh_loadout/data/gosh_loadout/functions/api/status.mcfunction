execute if data storage gosh_loadout:runtime info.optional_missing run function gosh_loadout:internal/dependencies
tellraw @s [{"text":"[gosh_loadout] "},{"nbt":"info","storage":"gosh_loadout:runtime"}]
tellraw @s [{"text":"已保存的配装和补给难度  ","color":"aqua"},{"nbt":"slots","storage":"gosh_loadout:state"},{"text":"  档位 ","color":"gray"},{"nbt":"tier","storage":"gosh_loadout:state"},{"text":"  锁定 ","color":"gray"},{"nbt":"locked","storage":"gosh_loadout:state"}]
