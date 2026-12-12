advancement revoke @s only gosh_safehouse:ui/muscle_car
execute if data storage gosh_safehouse:runtime {info:{state:"active"}} if data storage gosh_safehouse:state {installed:1b} unless score @s gosh.sh.car_cd matches 1.. run function gosh_safehouse:internal/ui/car
