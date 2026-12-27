data modify storage gosh_protocol:call result set value {ok:0b,reason:"not_ready"}
execute if data storage gosh_chapter:work loadout_reason run data modify storage gosh_protocol:call result.detail set from storage gosh_chapter:work loadout_reason
execute if data storage gosh_chapter:work {loadout_reason:"no_loadout"} run tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"先到 204 室东墙选枪。","color":"gray"}]
execute if data storage gosh_chapter:work {loadout_reason:"missing_in_inventory"} run tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"选好的枪没带上。拿好再来。","color":"gray"}]
execute unless data storage gosh_chapter:work {loadout_reason:"no_loadout"} unless data storage gosh_chapter:work {loadout_reason:"missing_in_inventory"} run tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"还没准备好。回东墙检查一下装备。","color":"gray"}]
