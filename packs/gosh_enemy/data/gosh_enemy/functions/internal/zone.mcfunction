data remove storage gosh_enemy:work z
execute unless data storage gosh_enemy:work req.zone if data storage gosh_enemy:work s.zones.main unless data storage gosh_enemy:work s.zones.upper unless data storage gosh_enemy:work s.zones.lower unless data storage gosh_enemy:work s.zones."1a" unless data storage gosh_enemy:work s.zones."1b" run data modify storage gosh_enemy:work req.zone set value "main"
execute if data storage gosh_enemy:work req{zone:"main"} run data modify storage gosh_enemy:work z set from storage gosh_enemy:work s.zones.main
execute if data storage gosh_enemy:work req{zone:"upper"} run data modify storage gosh_enemy:work z set from storage gosh_enemy:work s.zones.upper
execute if data storage gosh_enemy:work req{zone:"lower"} run data modify storage gosh_enemy:work z set from storage gosh_enemy:work s.zones.lower
execute if data storage gosh_enemy:work req{zone:"1a"} run data modify storage gosh_enemy:work z set from storage gosh_enemy:work s.zones."1a"
execute if data storage gosh_enemy:work req{zone:"1b"} run data modify storage gosh_enemy:work z set from storage gosh_enemy:work s.zones."1b"
execute if data storage gosh_enemy:work req{zone:"main"} run scoreboard players set #zone gosh.en.tmp 1
execute if data storage gosh_enemy:work req{zone:"upper"} run scoreboard players set #zone gosh.en.tmp 2
execute if data storage gosh_enemy:work req{zone:"lower"} run scoreboard players set #zone gosh.en.tmp 3
execute if data storage gosh_enemy:work req{zone:"1a"} run scoreboard players set #zone gosh.en.tmp 4
execute if data storage gosh_enemy:work req{zone:"1b"} run scoreboard players set #zone gosh.en.tmp 5
execute unless data storage gosh_enemy:work z run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_zone"}
execute if data storage gosh_enemy:work z run data modify storage gosh_enemy:work out.zone set from storage gosh_enemy:work req.zone
