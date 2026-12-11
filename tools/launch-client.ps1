<#
  直接启动 1.20.1-Forge 客户端（复刻 PCL 的启动参数，版本隔离模式），用于验证整合包能进游戏。
  用法: powershell -ExecutionPolicy Bypass -File tools\launch-client.ps1 [-MemoryMB 4096]
#>
param(
  [string]$Version = '1.20.1-Forge_47.4.29',
  [int]$MemoryMB = 4096,
  [string]$McDir = 'E:\Games\.minecraft',
  [string]$Username = 'origisxu',
  [string]$Uuid = '828c040b-c7c9-424c-895f-eef4d600a31f',
  [string]$AccessToken = '0'
)

$ErrorActionPreference = 'Stop'
$verDir = Join-Path (Join-Path $McDir 'versions') $Version
$jsonPath = Join-Path $verDir "$Version.json"
if (-not (Test-Path $jsonPath)) { throw "找不到版本 json: $jsonPath" }
$j = Get-Content $jsonPath -Raw -Encoding UTF8 | ConvertFrom-Json

$libDir = Join-Path $McDir 'libraries'
$nativesDir = Join-Path $verDir 'natives-client'
$gameDir = $verDir
New-Item -ItemType Directory -Force -Path $nativesDir | Out-Null

Add-Type -AssemblyName System.IO.Compression.FileSystem
$cpEntries = New-Object System.Collections.Generic.List[string]
foreach ($lib in $j.libraries) {
  $art = $lib.downloads.artifact
  if ($art -and $art.path) {
    $full = Join-Path $libDir ($art.path -replace '/', '\')
    if (Test-Path $full) { $cpEntries.Add($full) }
  }
  $nat = $lib.downloads.classifiers.'natives-windows'
  if ($nat -and $nat.path) {
    $nfull = Join-Path $libDir ($nat.path -replace '/', '\')
    if (Test-Path $nfull) {
      $zip = [System.IO.Compression.ZipFile]::OpenRead($nfull)
      try {
        foreach ($e in $zip.Entries) {
          if ($e.FullName.EndsWith('/')) { continue }
          if ($e.FullName -like 'META-INF/*') { continue }
          $target = Join-Path $nativesDir $e.FullName
          New-Item -ItemType Directory -Force -Path (Split-Path $target) | Out-Null
          [System.IO.Compression.ZipFileExtensions]::ExtractToFile($e, $target, $true)
        }
      } finally { $zip.Dispose() }
    }
  }
}
$clientJar = Join-Path $verDir "$Version.jar"
if (Test-Path $clientJar) { $cpEntries.Add($clientJar) }

$classpath = ($cpEntries | Select-Object -Unique) -join ';'

$vars = @{
  '${natives_directory}' = $nativesDir
  '${launcher_name}' = 'PCL'
  '${launcher_version}' = '2'
  '${classpath}' = $classpath
  '${version_name}' = $Version
  '${library_directory}' = $libDir
  '${classpath_separator}' = ';'
  '${auth_player_name}' = $Username
  '${game_directory}' = $gameDir
  '${assets_root}' = (Join-Path $McDir 'assets')
  '${assets_index_name}' = [string]$j.assetIndex.id
  '${auth_uuid}' = $Uuid
  '${auth_access_token}' = $AccessToken
  '${clientid}' = ''
  '${auth_xuid}' = ''
  '${user_type}' = 'legacy'
  '${version_type}' = 'release'
  '${resolution_width}' = '1280'
  '${resolution_height}' = '720'
  '${quickPlayPath}' = ''
  '${quickPlaySingleplayer}' = ''
  '${quickPlayMultiplayer}' = ''
  '${quickPlayRealms}' = ''
}

function Resolve-List($list) {
  $out = New-Object System.Collections.Generic.List[string]
  foreach ($item in $list) {
    $vals = @()
    if ($item -is [string]) { $vals = @($item) }
    elseif ($item -and $item.value) { $vals = @($item.value) }
    foreach ($v in $vals) {
      if ($null -eq $v) { continue }
      $s = [string]$v
      foreach ($k in $vars.Keys) { $s = $s.Replace($k, $vars[$k]) }
      $out.Add($s)
    }
  }
  return $out
}

$jvmArgs = Resolve-List $j.arguments.jvm
$gameArgs = Resolve-List $j.arguments.game
$skipJvm = @('-XstartOnFirstThread')
$dropGame = @('--demo', '--quickPlayPath', '--quickPlaySingleplayer', '--quickPlayMultiplayer', '--quickPlayRealms')
$cleanGame = New-Object System.Collections.Generic.List[string]
for ($i = 0; $i -lt $gameArgs.Count; $i++) {
  if ($dropGame -contains $gameArgs[$i]) {
    if ($i + 1 -lt $gameArgs.Count -and $gameArgs[$i + 1] -notmatch '^--') { $i++ }
    continue
  }
  $cleanGame.Add($gameArgs[$i])
}

$java = 'java'
$argList = New-Object System.Collections.Generic.List[string]
$argList.Add("-Xmx${MemoryMB}M")
$argList.Add('-Dfml.ignoreInvalidMinecraftCertificates=true')
$argList.Add('-Dfml.ignorePatchDiscrepancies=true')
foreach ($a in $jvmArgs) { if ($skipJvm -notcontains $a) { $argList.Add($a) } }
$argList.Add($j.mainClass)
foreach ($a in $cleanGame) { $argList.Add($a) }

Write-Host "启动版本: $Version"
Write-Host "游戏目录: $gameDir"
Write-Host "日志: $gameDir\logs\latest.log"
& $java @argList 2>&1 | ForEach-Object { $_ }
