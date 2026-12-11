# 开发环境说明（本机已探明，2026-12-11）

> 这份文档记录**本机真实路径**，换机器时按同样的结构重建即可。
> 如果不知道自己的路径，删掉「本机」小节，只保留「从零搭建」。

## 一、本机现状

| 项目 | 位置 / 值 |
| :--- | :--- |
| 启动器 | **PCL2**，`E:\Games\Plain Craft Launcher 2.exe`，配置目录 `E:\Games\PCL` |
| 游戏目录 | **`E:\Games\.minecraft`**（不是 `%APPDATA%\.minecraft`，那里是空壳） |
| 目标实例 | **`E:\Games\.minecraft\versions\1.20.1-Forge_47.4.29`** |
| 实例 mods | `E:\Games\.minecraft\versions\1.20.1-Forge_47.4.29\mods`（版本隔离开启，PCL 的设置里 `LaunchArgumentIndieV2:4`） |
| 内存 | 物理 15.6 GB，整合包建议分配 6~8 GB |
| Java | PATH 上 `java` 是 17.0.1（够用）；另装有 jdk-11 / jdk-17 / PCL 自带 runtime |

Forge 已装好（`libraries/net/minecraftforge/forge/1.20.1-47.4.29` 有 client + universal jar），**不需要重装**。

## 二、仓库 → 实例的链接（一次性，做一次永远受益）

在**管理员 PowerShell** 里执行，改完游戏内 `/reload` 即生效，不用来回复制文件：

```powershell
$instance = 'E:\Games\.minecraft\versions\1.20.1-Forge_47.4.29'
$repo     = 'E:\自制地图\mc-goshmap'

# KubeJS 脚本（若实例里已有同名目录，先删除或改名）
New-Item -ItemType Junction -Path "$instance\kubejs" -Target "$repo\kubejs" -Force

# 资源包（贴图/音效）
New-Item -ItemType Junction -Path "$instance\resourcepacks\gosh_assets" -Target "$repo\resourcepacks\gosh_assets" -Force
```

数据包**不进实例根目录**，而是放在存档里，等世界建好后再链接：

```powershell
# 先建世界（超平坦沙漠，见下），再把存档里的 datapacks 指向仓库
$world = "$instance\saves\gosh_ch1"
New-Item -ItemType Junction -Path "$world\datapacks" -Target "$repo\datapacks" -Force
```

> 判断链接是否成功：`Get-Item "$instance\kubejs" | Select LinkType, Target`，`LinkType` 应显示 `Junction`。
> 删除链接用 `cmd /c rmdir "$instance\kubejs"`（**不要**用 `Remove-Item -Recurse`，会删掉真实内容）。

## 三、从零搭建（换机器时）

1. 装 **Java 17**，`java -version` 确认。
2. PCL2 新建实例：游戏版本 **1.20.1**，安装 **Forge 47.4.29**（或该线最新 47.x），开启**版本隔离**。
3. 启动一次游戏，确认能进主菜单后退出（生成 `options.txt`、`mods/` 等目录）。
4. 在仓库根目录同步 Mod：
   ```powershell
   powershell -ExecutionPolicy Bypass -File tools\fetch-mods.ps1 -ModsDir "<你的实例>\mods"
   ```
5. 建世界：**超平坦**，预设选 **`Desert`**（沙漠），难度**普通**，游戏模式**创造**，**允许作弊**打开——调试期必须有命令权限。
6. 完成第二节的 3 个 junction。
7. 进游戏验证：`/reload` → 聊天栏出现 `[gosh] 第一章数据包已加载`；`/function gosh:debug/goto_10` → 传送成功。

## 三·五、当前存档参数（2026-12-11 实测）

| 项目 | 值 |
| :--- | :--- |
| 存档名 | `新的世界`（`saves\新的世界`） |
| 生成器 | `minecraft:flat`，`biome: minecraft:desert` |
| 地层（从 y=-64 起） | 基岩×1 + 石头×3 + 砂岩×52 + 沙子×8 → **地表顶层 y=-1，站立面 y=0** |
| 结构 | `features:1`，会生成村庄/沙漠神殿/废弃矿井/要塞 |
| Spawn | `0, 0, 0` |
| 游戏模式 / 难度 | 创造 / 普通，`allowCommands:1` |

> **重要**：所有 `goto_XX` 的传送高度都是 **y=1**（站在 y=0 的地面上）。以后如果改了世界高度，记得同步这 6 个函数。
> 生成结构目前是开着的；如果你发现村庄/神殿压到了搭建区，可以把 `level.dat` 的 `features` 改 0（需要重开世界或改 NBT）。


## 四、常用命令

| 场景 | 命令 |
| :--- | :--- |
| 重载函数 + KubeJS | `/reload` |
| 跳到某阶段 | `/function gosh:debug/goto_0` … `goto_50` |
| 看清计分板 | `/scoreboard objectives setdisplay sidebar gosh_stage` |
| 手动发枪（Phase 1 用） | 见 `docs/05-action-plan.md` Phase 1 |
| 备份世界 | 退出游戏后复制整个 `saves\gosh_ch1` 到 `backups\` |
