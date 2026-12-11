# gosh:debug/give_materials —— 给够造齐 5 把枪的材料（工作台验证/调试用）
# 用法：/function gosh:debug/give_materials
#
# 背景（反编译 GunSmithTableMenu.doCraft 确认）：
#   工作台是「点配方 → 点制造」，材料从**背包直接扣**；材料不够时点了**完全没反应**（代码里是 return，
#   不报错不提示），很容易误判成「工作台坏了」。另外成品是掉在**脚下地上**，不是进背包。
#   创造模式会跳过扣材料（isCreative 分支），所以创造模式下随便点都能造。
#
# 材料按枪包 recipes/gun/*.json 实读：
#   M9A4 16 铁 / M870 25 铁+12 原木 / MP5A5 36 铁+4 青金石 / AK47 38 铁+6 青金石+10 原木 /
#   M700 45 铁+4 金+1 钻 —— 全部各造一把合计 160 铁 + 10 青金石 + 22 原木 + 4 金 + 1 钻
give @s minecraft:iron_ingot 192
give @s minecraft:lapis_lazuli 16
give @s minecraft:oak_log 32
give @s minecraft:gold_ingot 8
give @s minecraft:diamond 3
tellraw @s [{"text":"[gosh] ","color":"gray"},{"text":"材料已发放：铁 192 / 青金石 16 / 原木 32 / 金 8 / 钻石 3（5 把枪各造一把还有余）","color":"green"}]
tellraw @s [{"text":"[gosh] ","color":"gray"},{"text":"用法：右键工作台 → 左边选配方 → 点制造；成品掉在脚边地上，记得低头捡","color":"white"}]
