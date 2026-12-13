# mode 1 换枪或预设，2 配件，3 只补差额，4 回档，5 清除，6 调试按新额度重算备弹。
function gosh_loadout:internal/settle/cleanup
data modify storage gosh_loadout:work target set from storage gosh_loadout:state slots
scoreboard players set #mode gosh.lo.tmp 1
scoreboard players set #replace1 gosh.lo.tmp 0
scoreboard players set #replace2 gosh.lo.tmp 0
