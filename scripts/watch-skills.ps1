param(
    [string]$VaultPath = "C:\Users\Lenovo\Documents\skills-vault"
)

$ErrorActionPreference = "Continue"
$RootsFile = Join-Path $VaultPath "vault\roots.json"
$SyncScript = Join-Path $VaultPath "scripts\sync-skills.ps1"
$LogFile = Join-Path $VaultPath "vault\logs\sync.log"

function Write-WatchLog {
    param([string]$Msg)
    $ts = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
    Add-Content -Path $LogFile -Value "[$ts] [WATCHER] $Msg" -Encoding UTF8 -ErrorAction SilentlyContinue
}

if (-not (Test-Path $RootsFile)) { exit 1 }
$Roots = Get-Content -Path $RootsFile -Raw -Encoding UTF8 | ConvertFrom-Json

$Watchers = @()
$script:PendingSync = $false
$script:LastEventUtc = [DateTime]::MinValue

$Action = {
    $p = $Event.SourceEventArgs.FullPath
    if ($p -match '[\\/]\.git([\\/]|$)' -or $p -match '[\\/]skills-vault([\\/]|$)' -or $p -match '\.(log|tmp)$') {
        return
    }
    $script:PendingSync = $true
    $script:LastEventUtc = [DateTime]::UtcNow
}

foreach ($r in $Roots) {
    if (-not $r.enabled) { continue }
    $watchPath = $r.path
    $filter = "*"
    if ($r.kind -eq "rules") {
        if (-not (Test-Path $watchPath)) { continue }
        $filter = Split-Path $watchPath -Leaf
        $watchPath = Split-Path $watchPath -Parent
    }
    if (-not (Test-Path $watchPath)) { continue }

    $fsw = New-Object System.IO.FileSystemWatcher
    $fsw.Path = $watchPath
    $fsw.Filter = $filter
    $fsw.IncludeSubdirectories = ($r.kind -ne "rules")
    $fsw.NotifyFilter = [System.IO.NotifyFilters]::FileName -bor [System.IO.NotifyFilters]::DirectoryName -bor [System.IO.NotifyFilters]::LastWrite
    $fsw.EnableRaisingEvents = $true

    Register-ObjectEvent -InputObject $fsw -EventName Created -Action $Action | Out-Null
    Register-ObjectEvent -InputObject $fsw -EventName Changed -Action $Action | Out-Null
    Register-ObjectEvent -InputObject $fsw -EventName Deleted -Action $Action | Out-Null
    Register-ObjectEvent -InputObject $fsw -EventName Renamed -Action $Action | Out-Null
    $Watchers += $fsw
}

Write-WatchLog "Started FileSystemWatcher on $($Watchers.Count) enabled roots (90s debounce)."

try {
    while ($true) {
        Start-Sleep -Seconds 5
        if ($script:PendingSync) {
            $elapsed = ([DateTime]::UtcNow - $script:LastEventUtc).TotalSeconds
            if ($elapsed -ge 90) {
                $script:PendingSync = $false
                Write-WatchLog "Debounce 90s elapsed; triggering sync-skills.ps1."
                try {
                    & powershell.exe -NoProfile -NonInteractive -ExecutionPolicy Bypass -File $SyncScript -VaultPath $VaultPath | Out-Null
                } catch {
                    Write-WatchLog "Sync execution error: $($_.Exception.Message)"
                }
            }
        }
    }
} finally {
    foreach ($w in $Watchers) {
        $w.EnableRaisingEvents = $false
        $w.Dispose()
    }
}
