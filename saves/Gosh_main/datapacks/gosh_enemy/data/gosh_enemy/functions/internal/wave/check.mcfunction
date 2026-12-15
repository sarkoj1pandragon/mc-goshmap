data modify storage gosh_enemy:work wave set from storage gosh_enemy:work s.wave
data modify storage gosh_enemy:work wave set from storage gosh_enemy:work z.wave
execute if data storage gosh_enemy:work req{power_cut:1b} run data remove storage gosh_enemy:work wave[2]
execute unless data storage gosh_enemy:work wave[0] run data modify storage gosh_enemy:work out.errors append value {reason:"invalid_wave"}
execute if data storage gosh_enemy:work wave[3] run data modify storage gosh_enemy:work out.errors append value {reason:"invalid_wave"}
execute if data storage gosh_enemy:work wave[0] run data modify storage gosh_enemy:work unit set from storage gosh_enemy:work wave[0]
execute if data storage gosh_enemy:work wave[0] run data modify storage gosh_enemy:work unit.wave_slot set value 1
execute if data storage gosh_enemy:work wave[0] run function gosh_enemy:internal/wave/check_slot
execute if data storage gosh_enemy:work wave[1] run data modify storage gosh_enemy:work unit set from storage gosh_enemy:work wave[1]
execute if data storage gosh_enemy:work wave[1] run data modify storage gosh_enemy:work unit.wave_slot set value 2
execute if data storage gosh_enemy:work wave[1] run function gosh_enemy:internal/wave/check_slot
execute if data storage gosh_enemy:work wave[2] run data modify storage gosh_enemy:work unit set from storage gosh_enemy:work wave[2]
execute if data storage gosh_enemy:work wave[2] run data modify storage gosh_enemy:work unit.wave_slot set value 3
execute if data storage gosh_enemy:work wave[2] run function gosh_enemy:internal/wave/check_slot
