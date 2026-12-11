#requires -Version 5.1
<#
  fetch-mods.ps1 - sync the mc-goshmap mod set from Modrinth.

  Reads mods.json (slug list), resolves the newest <game_version>/<loader> build
  for each mod, downloads the primary jar into -ModsDir, then recursively pulls
  every "required" dependency. Finally rewrites docs/modlist.md from
  docs/modlist.template.md as a version ledger.

  NOTE: this file is intentionally ASCII-only, because Windows PowerShell 5.1
  parses a BOM-less UTF-8 script as ANSI and mangles non-ASCII text.

  Usage:
    powershell -ExecutionPolicy Bypass -File tools\fetch-mods.ps1 -ModsDir "<instance>\mods"
    powershell -ExecutionPolicy Bypass -File tools\fetch-mods.ps1 -ModsDir .\mods -DryRun
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$ModsDir,

    [string]$Manifest,
    [string]$Ledger,
    [string]$Template,
    [switch]$DryRun
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

$root = Split-Path -Parent $PSScriptRoot
if (-not $Manifest) { $Manifest = Join-Path $root 'mods.json' }
if (-not $Ledger) { $Ledger = Join-Path $root 'docs\modlist.md' }
if (-not $Template) { $Template = Join-Path $root 'docs\modlist.template.md' }

if (-not (Test-Path -LiteralPath $Manifest)) { throw "manifest not found: $Manifest" }
if (-not (Test-Path -LiteralPath $ModsDir)) {
    New-Item -ItemType Directory -Path $ModsDir -Force | Out-Null
}

$cfg = Get-Content -LiteralPath $Manifest -Raw -Encoding UTF8 | ConvertFrom-Json
$loader = $cfg.loader
$game = $cfg.game_version
$headers = @{ 'User-Agent' = 'mc-goshmap-fetch/1.0 (local dev tool)' }
$api = 'https://api.modrinth.com/v2'

function Get-Json([string]$url) {
    Invoke-RestMethod -Uri $url -Headers $headers -TimeoutSec 40
}

function Select-BestVersion($versions) {
    $all = @($versions)
    if ($all.Count -eq 0) { return $null }
    $rel = @($all | Where-Object { $_.version_type -eq 'release' })
    $pool = if ($rel.Count -gt 0) { $rel } else { $all }
    $pool | Sort-Object { [datetime]$_.date_published } -Descending | Select-Object -First 1
}

$seen = @{}
$queue = New-Object System.Collections.Queue
foreach ($m in $cfg.mods) {
    if ($m.enabled -eq $false) { continue }
    $queue.Enqueue([pscustomobject]@{ Ref = $m.slug; Group = $m.group })
}

$rows = New-Object System.Collections.ArrayList

while ($queue.Count -gt 0) {
    $item = $queue.Dequeue()

    try { $proj = Get-Json "$api/project/$($item.Ref)" }
    catch { Write-Warning "cannot resolve '$($item.Ref)': $($_.Exception.Message)"; continue }

    if ($seen.ContainsKey($proj.id)) { continue }
    $seen[$proj.id] = $true

    try {
        $versions = @(Get-Json ("$api/project/{0}/version?loaders=%5B%22{1}%22%5D&game_versions=%5B%22{2}%22%5D" -f $proj.id, $loader, $game))
    } catch {
        Write-Warning "cannot list versions for '$($proj.slug)': $($_.Exception.Message)"
        continue
    }

    $ver = Select-BestVersion $versions
    if (-not $ver) {
        Write-Warning ("no {0}/{1} build for {2}" -f $game, $loader, $proj.slug)
        continue
    }

    $file = $ver.files | Where-Object { $_.primary } | Select-Object -First 1
    if (-not $file) { $file = $ver.files | Select-Object -First 1 }

    $dest = Join-Path $ModsDir $file.filename
    $status = 'exists'
    if (-not (Test-Path -LiteralPath $dest)) {
        if ($DryRun) {
            $status = 'would-fetch'
        } else {
            Invoke-WebRequest -Uri $file.url -OutFile $dest -Headers $headers -TimeoutSec 300
            $status = 'downloaded'
        }
    }

    if (-not $DryRun -and $file.hashes.sha1) {
        $hash = (Get-FileHash -LiteralPath $dest -Algorithm SHA1).Hash.ToLower()
        if ($hash -ne $file.hashes.sha1.ToLower()) {
            Write-Warning "SHA1 mismatch: $($file.filename)"
            $status = 'hash-mismatch'
        }
    }

    [void]$rows.Add([pscustomobject]@{
            Group   = if ($item.Group) { $item.Group } else { 'dependency' }
            Title   = $proj.title
            Slug    = $proj.slug
            Version = $ver.version_number
            File    = $file.filename
            Status  = $status
            Url     = "https://modrinth.com/mod/$($proj.slug)"
        })

    foreach ($dep in $ver.dependencies) {
        if ($dep.dependency_type -eq 'required' -and $dep.project_id) {
            $queue.Enqueue([pscustomobject]@{ Ref = $dep.project_id; Group = 'dependency' })
        }
    }

    Write-Host ("{0,-11} {1,-52} {2}" -f $status, $file.filename, $ver.version_number)
}

$rowText = ($rows | Sort-Object Group, Title | ForEach-Object {
        '| {0} | {1} | {2} | `{3}` | {4} | [Modrinth]({5}) |' -f $_.Group, $_.Title, $_.Version, $_.File, $_.Status, $_.Url
    }) -join "`r`n"

$out = Get-Content -LiteralPath $Template -Raw -Encoding UTF8
$out = $out.Replace('<!--MODS_META-->', '')
$out = $out.Replace('<!--MODS_TABLE-->', $rowText)
$out = $out.Replace('<!--GAME-->', $game)
$out = $out.Replace('<!--LOADER-->', $loader)
$out = $out.Replace('<!--COUNT-->', [string]$rows.Count)
$out = $out.Replace('<!--DATE-->', (Get-Date -Format 'yyyy-MM-dd HH:mm'))

$ledgerDir = Split-Path -Parent $Ledger
if (-not (Test-Path -LiteralPath $ledgerDir)) {
    New-Item -ItemType Directory -Path $ledgerDir -Force | Out-Null
}
[System.IO.File]::WriteAllText($Ledger, $out, (New-Object System.Text.UTF8Encoding($false)))

Write-Host ""
Write-Host "done: $($rows.Count) jars -> $ModsDir"
Write-Host "ledger: $Ledger"
