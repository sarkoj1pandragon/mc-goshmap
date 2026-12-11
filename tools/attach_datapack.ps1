# attach_datapack.ps1
# 把仓库里的 gosh_chapter1 挂到某个存档的 datapacks 目录（默认用目录链接，改仓库=改世界）
#
# 用法：
#   powershell -ExecutionPolicy Bypass -File tools\attach_datapack.ps1 -World "新的世界"
#   powershell -ExecutionPolicy Bypass -File tools\attach_datapack.ps1 -World "新的世界" -Copy     # 复制而不是链接（给同伴打包用）
#
# 参数：
#   -World    存档目录名（saves 下的文件夹名）
#   -Instance 客户端实例目录，默认本机开发实例
#   -Copy     复制一份而不是建 junction（同伴机器上建议用这个，避免链接失效）

param(
    [Parameter(Mandatory = $true)][string]$World,
    [string]$Instance = "E:\Games\.minecraft\versions\1.20.1-Forge_47.4.29",
    [switch]$Copy
)

$ErrorActionPreference = "Stop"
$repo = Split-Path -Parent $PSScriptRoot
$source = Join-Path $repo "datapacks\gosh_chapter1"
$worldDir = Join-Path $Instance "saves\$World"
$target = Join-Path $worldDir "datapacks\gosh_chapter1"

if (-not (Test-Path (Join-Path $worldDir "level.dat"))) {
    Write-Error "找不到存档：$worldDir（先启动游戏把这个世界建出来，或检查 -World 名字）"
    exit 1
}
if (-not (Test-Path (Join-Path $source "pack.mcmeta"))) {
    Write-Error "数据包源不存在：$source"
    exit 1
}

New-Item -ItemType Directory -Force (Split-Path -Parent $target) | Out-Null

if (Test-Path $target) {
    $item = Get-Item $target -Force
    if ($Copy) {
        Remove-Item $target -Recurse -Force
        Write-Host "已删除旧数据包目录，准备复制新的"
    } elseif ($item.LinkType -eq "Junction") {
        Write-Host "已存在链接，跳过：$target -> $($item.Target)"
        exit 0
    } else {
        Write-Error "$target 已存在且不是链接。加 -Copy 会整体覆盖它（可能是同伴手工放的数据包），确认后再跑。"
        exit 1
    }
}

if ($Copy) {
    Copy-Item $source $target -Recurse -Force
    Write-Host "已复制数据包 -> $target"
} else {
    New-Item -ItemType Junction -Path $target -Target $source | Out-Null
    Write-Host "已创建目录链接：$target -> $source"
}

$mcmeta = Get-Content (Join-Path $target "pack.mcmeta") -Raw | ConvertFrom-Json
Write-Host ("完成。pack_format=" + $mcmeta.pack.pack_format + "；进游戏后 /reload，聊天栏应出现 [gosh] 第一章数据包已加载")
