# 支线 NPC 皮肤制作与合并目标

银溪镇所有支线 NPC 共用一个单机外观模组。**交付文件统一为 `dist/npc-skins/gosh_npc_skins.jar`**。每次构建都会打入[皮肤清单](../../../tools/npc_skins/skins.json)里的全部角色。当前已收录[乔](乔支线.md)和[露丝](露丝支线.md)，已做离线检查，实机待验收。

## 新增一位角色

1. **确认身份。** 从[剧情角色表](../../../tools/silver_items/joe/story.py)的 `ACTORS` 找到角色 ID，在[刷怪蛋脚本](../../../tools/silver_items/server.js)的 `npcEgg` 核对实体标签。露丝的 ID 是 `ruth`，实体标签是 `sc.ruth`。她在乔的调查和自己的支线中共用一张皮肤。新人物先在任务侧登记身份，避免给同一个人分配多个 ID。
2. **确定造型。** 先读角色第一次出场、重复出现的小动作和最后一幕。选一个远看能认出的轮廓和一个近看能认出的物件。乔保留眼镜和左脸旧伤，露丝用薄荷绿制服与红牌房钥匙。剧情未指定的发色、服装属于美术选择。遵循[项目美术风格](../../02-style-guide.md)，避免提前画出会泄露剧情的证物。
3. **画贴图。** 将单帧 64×64 RGBA PNG 放入[统一皮肤目录](../../../resourcepacks/gosh_assets/assets/gosh/entity/npc/)，文件名为 `<角色ID>.png`。按 Java 版玩家皮肤展开图画满头、躯干和四肢的六个底面，底层全部不透明。把眼镜、刘海、袖口等放到第二层，空白保留透明。正视时角色自己的左脸在画面右侧。
4. **登记臂型。** 在[皮肤清单](../../../tools/npc_skins/skins.json)里追加一项，保留已有条目。键使用小写角色 ID，省去 `sc.` 和 `.png`。值为 `classic`（4 像素宽臂，参考[乔](../../../resourcepacks/gosh_assets/assets/gosh/entity/npc/joe.png)）或 `slim`（3 像素细臂，参考[露丝](../../../resourcepacks/gosh_assets/assets/gosh/entity/npc/ruth.png)）。细臂要按对应模板移动侧面和背面，留空未使用的列。
5. **重新构建整个模组。** 例如给已经登记的梅制作皮肤时，先画 `mei.png`，再按实际臂型追加 `"mei": "classic"` 或 `"mei": "slim"`。渲染器和打包脚本会读取同一份清单。只替换已有角色的画稿时，若臂型不变，覆盖同名 PNG 后重新构建即可。

## 构建与离线检查

在仓库根目录使用 JDK 17、Python 3.11 以上和 Pillow。脚本复用[任务模组的本地库路径](../../../tools/silver_items/joe/build.py)，需要本地 Minecraft Java 1.20.1、Forge 47.4.29 的版本 JSON 和编译库。默认游戏根目录为 `E:/Games/.minecraft`，其他位置可用 PowerShell 设置 `$env:GOSH_MC`，指向含有 `libraries` 和 `versions` 的目录。

已安装 uv 时，下面的命令会按脚本声明准备 Pillow。已配置 Python 和 Pillow 的环境也可以执行 `python -B tools/npc_skins/build.py`。

```powershell
uv run --python 3.12 tools/npc_skins/build.py
```

[构建脚本](../../../tools/npc_skins/build.py)检查角色 ID、重复项、臂型和底层透明缺口，编译后执行[标签匹配测试](../../../tools/npc_skins/SkinCheck.java)，再核对 JAR 内贴图与源文件。构建不会启动游戏或写入存档。失败时先看报错，旧 JAR 可能仍在输出目录，以本次命令成功完成为准。

- 打开 `dist/npc-skins/<角色ID>-preview.png` 查看[离线渲染](../../../tools/npc_skins/preview.py)的正面、斜前和斜后视图。检查左右方向、袖口与手掌、发尾与衣领、腰带与裤腿交界。预览图仅供检查。
- 打包后，贴图位于 JAR 中的 `assets/gosh_joe_skin/textures/entity/<角色ID>.png`。保留原有模组 ID `gosh_joe_skin`，方便从乔的单人版升级。清单决定哪些 PNG 入包。

## 安装与实机验收

1. 在独立测试实例的 `mods/` 中只保留一份新版 `gosh_npc_skins.jar`。若已装 `gosh_joe_skin-1.0.0.jar`，先将它移出 `mods/`。保留原有任务模组 `gosh_joe` 和 KubeJS 脚本。贴图已内置，无需向存档安装资源包。
2. 使用独立测试存档副本，检查旧 NPC 和新生成的 NPC。[渲染器](../../../tools/npc_skins/NpcSkins.java)仅为带有一个已登记身份标签的村民换外观。普通村民、同名村民和带多个已登记身份标签的村民保留原外观。仍显示村民时，检查是否为单人整合服务器、实体是否为村民、实际标签与清单是否一致。
3. 分别检查新旧角色，重进世界并重载资源。试一次对话、取消、物品交付和跨支线话题切换。外观模组不改实体、碰撞箱、任务或背包。卸下外观模组后应恢复村民外观。

本流程只覆盖支线 NPC 外观。剧情与道具接入见[支线制作与设计路径](支线制作与设计路径.md)。
