# ============================================================
# tools/install_module.ps1 — 把 module\ 下的任意模块装进任意世界
#
# 用法（在本仓库根目录执行）：
#   .\tools\install_module.ps1 -World "新的世界"                          # 默认装 gosh_safehouse
#   .\tools\install_module.ps1 -World "新的世界" -Module gosh_trap        # 装指定模块
#   .\tools\install_module.ps1 -World "E:\某处\我的场景" -Link            # junction，改仓库即时生效
#
# 装完进游戏依次执行：
#   /reload
#   /datapack enable "file/gosh_safehouse"   （若提示未启用）
#   /function gosh:module/install            （站在想拼模块的位置）
# ============================================================
param(
    [Parameter(Mandatory = $true)][string]$World,
    [string]$Module = 'gosh_safehouse',
    [string]$Instance = 'E:\Games\.minecraft\versions\1.20.1-Forge_47.4.29',
    [switch]$Link
)

$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
$source = Join-Path $repo "module\$Module"

if (-not (Test-Path (Join-Path $source 'pack.mcmeta'))) {
    throw "找不到模块（缺 pack.mcmeta）：$source`n可用模块见 module\INDEX.md"
}
if (-not (Test-Path (Join-Path $repo 'module\INDEX.md'))) {
    throw "仓库结构异常：缺 module\INDEX.md（是不是在 tools\ 里直接跑了？请在仓库根目录执行）"
}

# 世界目录：绝对路径直接用，否则按实例 saves 解析
if ([System.IO.Path]::IsPathRooted($World)) {
    $worldDir = $World
} else {
    $worldDir = Join-Path $Instance "saves\$World"
}
if (-not (Test-Path (Join-Path $worldDir 'level.dat'))) {
    throw "不是世界目录（缺 level.dat）：$worldDir"
}

$target = Join-Path $worldDir "datapacks\$Module"
$dp = Split-Path -Parent $target
if (-not (Test-Path $dp)) { New-Item -ItemType Directory -Path $dp | Out-Null }

# 已有同名内容先清掉（复制/链接二选一）
if (Test-Path $target) {
    $item = Get-Item $target -Force
    if ($item.LinkType) { $item.Delete() } else { Remove-Item $target -Recurse -Force }
}

if ($Link) {
    New-Item -ItemType Junction -Path $target -Target $source | Out-Null
    Write-Host "[OK] 已用 junction 链接：$target -> $source" -ForegroundColor Green
} else {
    Copy-Item $source $target -Recurse -Force
    Write-Host "[OK] 已复制到：$target" -ForegroundColor Green
}

$functions = @(Get-ChildItem (Join-Path $target 'data') -Recurse -Filter '*.mcfunction' -ErrorAction SilentlyContinue).Count
Write-Host "[OK] 函数文件：$functions 个" -ForegroundColor Green
Write-Host ""
Write-Host "接下来进游戏执行：" -ForegroundColor Cyan
Write-Host '  /reload'
Write-Host "  /datapack enable `"file/$Module`"   # 若提示未启用"
Write-Host "  入口命令见 module\$Module\README.md（gosh_safehouse 是 /function gosh:module/install）"
