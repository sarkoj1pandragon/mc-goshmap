# Mod 清单（Modlist 台账）

> 由 `tools/fetch-mods.ps1` 生成，请勿手改；增删 Mod 请改 `mods.json` 后重跑。

> 目标环境：Minecraft 1.20.1 / forge / 共 14 个 jar（含前置依赖）。生成时间：2026-12-11 14:19。

| 分组 | Mod | 版本 | jar 文件 | 状态 | 来源 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 核心 | [TACZ] NPCs | 2.1.0 | `tacznpcs-2.1.0-1.20.1.jar` | downloaded | [Modrinth](https://modrinth.com/mod/tacz-npcs) |
| 核心 | [TaCZ] Timeless and Classics Zero | 1.2.0-hotfix2 | `tacz-forge-1.20.1-1.2.0-hotfix2.jar` | downloaded | [Modrinth](https://modrinth.com/mod/timeless-and-classics-zero) |
| 核心 | KubeJS | 2001.6.5-build.26+forge | `kubejs-forge-2001.6.5-build.26.jar` | downloaded | [Modrinth](https://modrinth.com/mod/kubejs) |
| 核心 | PlayerRevive | 2.0.31 | `PlayerRevive_FORGE_v2.0.31_mc1.20.1.jar` | downloaded | [Modrinth](https://modrinth.com/mod/playerrevive) |
| 前置 | Architectury API | 9.2.14+forge | `architectury-9.2.14-forge.jar` | downloaded | [Modrinth](https://modrinth.com/mod/architectury-api) |
| 前置 | Cloth Config API | 11.1.136+forge | `cloth-config-11.1.136-forge.jar` | downloaded | [Modrinth](https://modrinth.com/mod/cloth-config) |
| 前置 | CreativeCore | 2.12.42 | `CreativeCore_FORGE_v2.12.42_mc1.20.1.jar` | downloaded | [Modrinth](https://modrinth.com/mod/creativecore) |
| 前置 | Geckolib | 4.8.6 | `geckolib-forge-1.20.1-4.8.6.jar` | downloaded | [Modrinth](https://modrinth.com/mod/geckolib) |
| 前置 | playerAnimator | 1.0.2-rc1+1.20-forge | `player-animation-lib-forge-1.0.2-rc1+1.20.jar` | downloaded | [Modrinth](https://modrinth.com/mod/playeranimator) |
| 前置 | Rhino | 2001.2.3-build.10+forge | `rhino-forge-2001.2.3-build.10.jar` | downloaded | [Modrinth](https://modrinth.com/mod/rhino) |
| 前置 | SmartBrainLib | 1.15 | `SmartBrainLib-forge-1.20.1-1.15.jar` | downloaded | [Modrinth](https://modrinth.com/mod/smartbrainlib) |
| 优化 | Embeddium | 0.3.31+mc1.20.1 | `embeddium-0.3.31+mc1.20.1.jar` | downloaded | [Modrinth](https://modrinth.com/mod/embeddium) |
| 优化 | FerriteCore | 6.0.1 | `ferritecore-6.0.1-forge.jar` | downloaded | [Modrinth](https://modrinth.com/mod/ferrite-core) |
| 优化 | ModernFix | 5.28.9+mc1.20.1 | `modernfix-forge-5.28.9+mc1.20.1.jar` | downloaded | [Modrinth](https://modrinth.com/mod/modernfix) |

## 同步方法

```powershell
# 在仓库根目录执行（换成你自己的版本目录）
powershell -ExecutionPolicy Bypass -File tools\fetch-mods.ps1 -ModsDir "E:\Games\.minecraft\versions\1.20.1-Forge_47.4.29\mods"
```

## 铁律

- 两人必须使用**同一批 jar**：队友复制整个 `mods/` 文件夹，不要各自去 CurseForge 点最新版。
- 升级任何 Mod 前先提交一次台账，出问题能对比回滚。
- `WorldEdit` / `Effortless Building` 等开发期 Mod **不写进 mods.json**，只在本地手动放，发布前必删。
