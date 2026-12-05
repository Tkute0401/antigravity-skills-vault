param(
    [string]$Target = $env:USERPROFILE,
    [string]$WorkspacePath = "",
    [switch]$Force,
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$VaultRoot = Split-Path $PSScriptRoot -Parent
$VaultDir = $PSScriptRoot
$ManifestFile = Join-Path $VaultDir "MANIFEST.json"
$Timestamp = (Get-Date).ToString("yyyyMMdd_HHmmss")
$BackupRoot = Join-Path $Target ".gemini\config\skills_backup_$Timestamp"

$Mapping = @(
    @{ Origin = "global-skills"; Src = (Join-Path $VaultDir "global\skills"); Dst = (Join-Path $Target ".gemini\config\skills") },
    @{ Origin = "global-plugins"; Src = (Join-Path $VaultDir "global\plugins"); Dst = (Join-Path $Target ".gemini\config\plugins") },
    @{ Origin = "legacy-skills"; Src = (Join-Path $VaultDir "legacy\skills"); Dst = (Join-Path $Target ".gemini\antigravity\skills") },
    @{ Origin = "agents-home"; Src = (Join-Path $VaultDir "agents-home\skills"); Dst = (Join-Path $Target ".agents\skills") }
)

if ($WorkspacePath) {
    $wsSkills = Join-Path $VaultDir "workspace-digital-supremacy\skills"
    if (Test-Path $wsSkills) {
        $Mapping += @{ Origin = "digital-supremacy"; Src = $wsSkills; Dst = (Join-Path $WorkspacePath "skills") }
    }
}

$RestoredCounts = @{}

foreach ($m in $Mapping) {
    $RestoredCounts[$m.Origin] = 0
    if (-not (Test-Path $m.Src)) { continue }

    $skillDirs = Get-ChildItem -Path $m.Src -Directory -ErrorAction SilentlyContinue
    if (-not $DryRun) {
        New-Item -ItemType Directory -Force -Path $m.Dst | Out-Null
    }

    foreach ($sd in $skillDirs) {
        $targetSkill = Join-Path $m.Dst $sd.Name
        if (Test-Path $targetSkill) {
            if (-not $Force) {
                Write-Output "[SKIP] Exists (use -Force to overwrite): $targetSkill"
                continue
            }
            if ($DryRun) {
                Write-Output "[DRY-RUN] Would back up $targetSkill -> $BackupRoot and overwrite"
            } else {
                New-Item -ItemType Directory -Force -Path $BackupRoot | Out-Null
                Copy-Item -Path $targetSkill -Destination (Join-Path $BackupRoot "$($m.Origin)_$($sd.Name)") -Recurse -Force
                Remove-Item -Path $targetSkill -Recurse -Force
                Copy-Item -Path $sd.FullName -Destination $targetSkill -Recurse -Force
            }
        } else {
            if ($DryRun) {
                Write-Output "[DRY-RUN] Would restore $($sd.Name) -> $targetSkill"
            } else {
                Copy-Item -Path $sd.FullName -Destination $targetSkill -Recurse -Force
            }
        }
        # Count restored SKILL.md entries (handles nested subskills identically to MANIFEST.json)
        $cnt = (Get-ChildItem -Path $sd.FullName -Recurse -Filter "SKILL.md" -File -ErrorAction SilentlyContinue | Measure-Object).Count
        $RestoredCounts[$m.Origin] += $cnt
    }
}

# Rules GEMINI.md (only if missing, unless -Force)
$rulesSrc = Join-Path $VaultDir "rules\GEMINI.md"
$rulesDst = Join-Path $Target ".gemini\GEMINI.md"
if (Test-Path $rulesSrc) {
    if ((Test-Path $rulesDst) -and -not $Force) {
        Write-Output "[SKIP] Rules file already exists: $rulesDst"
    } elseif ($DryRun) {
        Write-Output "[DRY-RUN] Would restore $rulesSrc -> $rulesDst"
    } else {
        New-Item -ItemType Directory -Force -Path (Split-Path $rulesDst -Parent) | Out-Null
        Copy-Item -Path $rulesSrc -Destination $rulesDst -Force
    }
}

# Compare per-origin counts vs MANIFEST.json
if (Test-Path $ManifestFile) {
    $manifest = Get-Content -Path $ManifestFile -Raw -Encoding UTF8 | ConvertFrom-Json
    $expected = @{}
    foreach ($item in $manifest) {
        if (-not $expected.ContainsKey($item.origin_id)) { $expected[$item.origin_id] = 0 }
        $expected[$item.origin_id]++
    }
    Write-Output "`n=== Restore Verification vs MANIFEST.json ==="
    foreach ($orig in ($expected.Keys | Sort-Object)) {
        $exp = $expected[$orig]
        $got = if ($RestoredCounts.ContainsKey($orig)) { $RestoredCounts[$orig] } else { 0 }
        $status = if ($exp -eq $got) { "MATCH" } else { "MISMATCH (expected $exp, restored $got)" }
        Write-Output "$orig : $got / $exp -> $status"
    }
}

Write-Output "`nRestart Antigravity, then check the Customizations menu."
