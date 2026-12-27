# 单人模式每次加载只查一次。先按书名、作者和旧版第三页筛选，用原槽换页，保留附加标签。
data remove storage gosh_safehouse:runtime check_briefing
data modify storage gosh_safehouse:work old_books set value []
data modify storage gosh_safehouse:work old_books append from entity @s Inventory[{id:"minecraft:written_book",tag:{title:"悬赏档案 #01",author:"线人",pages:['[{"text":"出击步骤\\n","color":"dark_aqua"},{"text":"东墙武器架：从 5 把中自由选配 2 把武器，不可重复\\n补给桌：检查弹药与 2 个战地急救包\\n门口黑色肌肉车：右键出发\\n难度与备弹档位由起始小屋统一控制。\\n[无线电 | 线人] 别拖太久，天亮前收尾。","color":"black"}]']}}]
execute if data storage gosh_safehouse:work old_books[0] run function gosh_safehouse:internal/migrate/briefing_slots
data remove storage gosh_safehouse:work old_books
