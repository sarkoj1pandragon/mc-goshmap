# gosh_hub — GOSH 起始小屋模块

Minecraft Java Edition **1.20.1** 原版数据包模块。提供一座荒漠安全屋、全局设置终端和六槽传送终端，可直接放进其他地图的 `datapacks/` 使用。

## 安装

1. 把整个 `gosh_hub` 文件夹放进世界存档的 `datapacks/` 目录。
2. 进入世界后执行 `/reload`，或重新打开世界。
3. 模块会在 `(0, 64, 0)` 自动建造小屋（`gosh:hub/auto_install`）。
4. 若想放到别的位置，先编辑 `data/gosh/functions/auto_install.mcfunction`，或在游戏里执行：

```mcfunction
execute positioned <x> <y> <z> run function gosh:hub/install
```

`y` 是地板层（小屋地板方块所在的 Y）。

## 玩家入口

- 右键屋内的**控制台**：全局设置
- 右键屋内的**传送台**：传送菜单
- 手持手册点击文字：设置 / 传送 / 回小屋
- 命令：`/function gosh:hub/menu`

## 全局设置

时间（白天/正午/黄昏/夜晚/时间流动）、天气（晴/雨/雷暴/天气循环）、难度、保留物品栏、生物破坏、立即重生、自然回血、火焰蔓延、生物生成、个人游戏模式、进服欢迎提示。

设置保存在 `#gosh` 的 `gosh.cfg.*` 计分板里，重载后自动应用。

## 传送

- 回小屋、回世界出生点、返回上一次传送前的位置
- 六个传送点：站在目标位置点“记录”，之后可“前往”或“清除”
- 支持主世界 / 下界 / 末地；传送点用 marker 实体保存位置

## 管理命令

```mcfunction
/function gosh:hub/rebuild      # 原地重建
/function gosh:hub/uninstall    # 移除小屋与实体（会清空范围）
/function gosh:hub/install      # 在当前位置安装（需先 positioned）
```

## 结构

```
gosh_hub/
  pack.mcmeta
  data/minecraft/tags/functions/{load,tick}.json
  data/gosh/functions/
    load.mcfunction
    tick.mcfunction
    setup.mcfunction
    install.mcfunction
    rebuild.mcfunction
    uninstall.mcfunction
    build.mcfunction
    build/{clear,site,shell,interior,exterior,entities}.mcfunction
    settings/...
    tp/...
    player/...
    ui/...
  data/gosh/advancements/ui/{settings_click,teleport_click}.json
```

## 说明与限制

- 只使用原版方块，不依赖任何模组。
- 建造范围约为以原点为中心的 25×23 格（含道路会更大），安装前请确认地形；`build/clear` 会清空该范围。
- “返回上次位置”是**全服共享**的一个点，适合单人地图；多人同时使用会互相覆盖。
- 传送点最多 6 个；每个槽位保存位置与维度。
- 目标是 1.20.1（`pack_format: 15`），其他版本需自行改 `pack.mcmeta` 并检查命令语法。
