# Mod 清单（Modlist 台账）

> 由 `tools/fetch-mods.ps1` 生成，请勿手改；增删 Mod 请改 `mods.json` 后重跑。

> 目标环境：Minecraft <!--GAME--> / <!--LOADER--> / 共 <!--COUNT--> 个 jar（含前置依赖）。生成时间：<!--DATE-->。

| 分组 | Mod | 版本 | jar 文件 | 状态 | 来源 |
| :--- | :--- | :--- | :--- | :--- | :--- |
<!--MODS_TABLE-->

## 同步方法

```powershell
# 在仓库根目录执行（换成你自己的版本目录）
powershell -ExecutionPolicy Bypass -File tools\fetch-mods.ps1 -ModsDir "E:\Games\.minecraft\versions\1.20.1-Forge_47.4.29\mods"
```

## 铁律

- 两人必须使用**同一批 jar**：队友复制整个 `mods/` 文件夹，不要各自去 CurseForge 点最新版。
- 升级任何 Mod 前先提交一次台账，出问题能对比回滚。
- `WorldEdit` / `Effortless Building` 等开发期 Mod **不写进 mods.json**，只在本地手动放，发布前必删。
