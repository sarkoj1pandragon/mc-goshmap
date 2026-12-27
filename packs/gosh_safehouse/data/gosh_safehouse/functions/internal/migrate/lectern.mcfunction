# 只替换线人的旧版档案正文，保留讲台页码、空讲台和玩家放的其他书。
execute if block ~ ~ ~-5 minecraft:lectern[has_book=true] if data block ~ ~ ~-5 Book{id:"minecraft:written_book",tag:{title:"悬赏档案 #01",author:"线人",pages:['[{"text":"出击步骤\\n","color":"dark_aqua"},{"text":"东墙武器架：从 5 把中自由选配 2 把武器，不可重复\\n补给桌：检查弹药与 2 个战地急救包\\n门口黑色肌肉车：右键出发\\n难度与备弹档位由起始小屋统一控制。\\n[无线电 | 线人] 别拖太久，天亮前收尾。","color":"black"}]']}} run data modify block ~ ~ ~-5 Book.tag.pages set from storage gosh_safehouse:runtime briefing.tag.pages
data remove storage gosh_safehouse:runtime check_lectern
