# Bug / 问题记录

> 规则：**发现就记，修完标 ✅**。每周五过一遍未关闭项。
> 格式：`日期 | 现象 | 复现步骤 | 影响 | 状态`

| 日期 | 现象 | 复现步骤 | 影响 | 状态 |
| :--- | :--- | :--- | :--- | :--- |
| 2026-12-11 | 数据包 `goto_20`/`goto_50` 的 `give gosh:keycard_*` 在物品注册前报错 | 执行 `/function gosh:debug/goto_20` | 仅控制台报错，不影响流程 | ⏳ 待 Phase 3 注册物品后启用 |
| 2026-12-11 | PCL 用 **Java 21 (Microsoft)** 启动 1.20.1 Forge 实例（Forge 官方推荐 17） | 查看 `logs/latest.log` 第 2 行 | 目前正常启动（31 秒进主菜单），但个别 Mod 可能在 21 上出问题 | 👀 观察；若出现 Mixin/ClassVersion 报错，在 PCL 版本设置里把 Java 固定到 17 |

## 已踩过的坑（含事故记录）

- **2026-12-11 批量替换把 6 个 `goto_*.mcfunction` 清空**：PowerShell 的 `-replace` 参数写错导致变量为 `$null`，`WriteAllText` 直接写了空文件。教训：**批量改文件前先 git commit**（已补：仓库每次改动都先提交），并且改完立刻 `Get-Content` 复查。
- **2026-12-11 弹药 id 写错导致整个函数加载失败**：TaCZ 的弹药**不是独立物品**，统一是 `tacz:ammo` + NBT `{AmmoId:"<口径>"}`（口径见枪包 `data/tacz/index/ammo/*.json`，如 `762x39`/`9mm`/`308`）。写 `tacz:762x39` 会报 `Unknown item`，整个 mcfunction 解析失败（`/function` 静默不执行，只改名字传送）。教训：**新函数先 `/reload` 看日志有没有 `Failed to load function`**。
- **PowerShell 脚本必须是纯 ASCII**：本机 `powershell.exe` 是 5.1，BOM-less UTF-8 的中文会被按 ANSI 解析导致语法错误。中文放到 `.md` 模板里，脚本只做拼接。
- **PCL 版本隔离**：实例的 `mods/` 不在 `.minecraft/mods`，在 `versions\<版本名>\mods`。装错地方表现为「Mod 没生效」。
- **`%APPDATA%\.minecraft` 是空壳**：不要往那里装东西。
