param(
    [string]$VaultPath = "C:\Users\Lenovo\Documents\skills-vault",
    [string]$RootsFile = "",
    [switch]$TestMode,
    [switch]$NoPush
)

$ErrorActionPreference = "Stop"

if (-not $RootsFile) { $RootsFile = Join-Path $VaultPath "vault\roots.json" }
$ScriptsDir = Join-Path $VaultPath "scripts"
$VaultDir = Join-Path $VaultPath "vault"
$LogsDir = Join-Path $VaultDir "logs"
$LogFile = Join-Path $LogsDir "sync.log"
$LockFile = Join-Path $ScriptsDir ".lock"
$ScanScript = Join-Path $ScriptsDir "scan-secrets.ps1"

New-Item -ItemType Directory -Force -Path $ScriptsDir, $VaultDir, $LogsDir | Out-Null

function Write-Log {
    param([string]$Msg)
    $ts = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
    $line = "[$ts] $Msg"
    if (Test-Path $LogFile) {
        $len = (Get-Item $LogFile).Length
        if ($len -ge 1048576) {
            for ($i = 3; $i -ge 1; $i--) {
                $src = if ($i -eq 1) { $LogFile } else { "$LogFile.$($i-1)" }
                $dst = "$LogFile.$i"
                if (Test-Path $src) { Move-Item -Force $src $dst }
            }
        }
    }
    Add-Content -Path $LogFile -Value $line -Encoding UTF8
}

# Lock file handling (20-minute stale threshold)
if (Test-Path $LockFile) {
    $lockInfo = Get-Item $LockFile
    $ageMin = ((Get-Date) - $lockInfo.LastWriteTime).TotalMinutes
    if ($ageMin -lt 20) {
        Write-Log "LOCKED: Another sync is in progress (lock age $([math]::Round($ageMin,1))m). Exiting."
        Write-Output "LOCKED: Another sync is in progress."
        exit 0
    } else {
        Write-Log "Clearing stale lock (age $([math]::Round($ageMin,1))m)."
        Remove-Item -Force $LockFile -ErrorAction SilentlyContinue
    }
}

Set-Content -Path $LockFile -Value "$PID|$((Get-Date).ToString('o'))" -Encoding UTF8

try {
    Write-Log "Starting sync (TestMode=$TestMode, NoPush=$NoPush)"

    $Roots = Get-Content -Path $RootsFile -Raw -Encoding UTF8 | ConvertFrom-Json
    $SkippedLarge = @()
    $SecretFindings = @()
    $IgnoreDirs = @("node_modules", ".venv", "venv", "__pycache__", ".git", "dist")
    $IgnoreFilePatterns = @(".env", ".env.*", "*.pem", "*.key", "*.pfx", "*.p12", "id_rsa*", "credentials*", "*token*", "*secret*", "*.sqlite", "*.db", "*.log", "*.tmp", "Thumbs.db")

    foreach ($root in $Roots) {
        if (-not $root.enabled) { continue }
        $srcPath = $root.path
        $dstPath = Join-Path $VaultPath $root.vault_rel

        if (-not (Test-Path $srcPath)) {
            Write-Log "Root missing (skipping): $($root.id) -> $srcPath"
            continue
        }

        if ($root.kind -eq "rules") {
            # Single file (e.g. GEMINI.md)
            $dstParent = Split-Path $dstPath -Parent
            New-Item -ItemType Directory -Force -Path $dstParent | Out-Null
            $scanJson = & $ScanScript -TargetPath $srcPath -BasePath (Split-Path $srcPath -Parent) -JsonOutput
            if ($LASTEXITCODE -eq 2 -and $scanJson) {
                $items = $scanJson | ConvertFrom-Json
                foreach ($it in $items) {
                    $SecretFindings += [PSCustomObject]@{ path = $root.vault_rel; rule = $it.rule; line = $it.line }
                }
                if (Test-Path $dstPath) { Remove-Item -Force $dstPath }
                Write-Log "Secret finding in rules file $($root.id); excluded."
            } else {
                Copy-Item -Path $srcPath -Destination $dstPath -Force
            }
            continue
        }

        # Check for large files (>50 MB) in source first (read-only)
        $largeInRoot = Get-ChildItem -Path $srcPath -Recurse -File -ErrorAction SilentlyContinue | Where-Object { $_.Length -gt 52428800 }
        $largeNames = @()
        foreach ($lf in $largeInRoot) {
            $relLf = $lf.FullName.Substring($srcPath.Length).TrimStart('\', '/')
            $SkippedLarge += [PSCustomObject]@{ path = "$($root.vault_rel)/$relLf"; size_mb = [math]::Round($lf.Length / 1MB, 2) }
            $largeNames += $lf.Name
        }

        New-Item -ItemType Directory -Force -Path $dstPath | Out-Null
        $xf = $IgnoreFilePatterns + $largeNames
        $rcArgs = @($srcPath, $dstPath, "/MIR", "/R:1", "/W:1", "/NFL", "/NDL", "/NJH", "/NJS", "/NP", "/XD") + $IgnoreDirs + @("/XF") + $xf
        $null = & robocopy @rcArgs
        if ($LASTEXITCODE -ge 8) {
            Write-Log "Robocopy warning/error ($LASTEXITCODE) on $($root.id)"
        }

        # Remove any >50 MB files if somehow copied
        Get-ChildItem -Path $dstPath -Recurse -File -ErrorAction SilentlyContinue | Where-Object { $_.Length -gt 52428800 } | Remove-Item -Force -ErrorAction SilentlyContinue

        # Secret scan mirrored directory and drop any flagged files
        $scanOut = & $ScanScript -TargetPath $dstPath -BasePath $VaultPath -JsonOutput
        if ($LASTEXITCODE -eq 2 -and $scanOut) {
            $parsed = $scanOut | ConvertFrom-Json
            if ($parsed -isnot [System.Array]) { $parsed = @($parsed) }
            foreach ($f in $parsed) {
                $SecretFindings += [PSCustomObject]@{ path = $f.path; rule = $f.rule; line = $f.line }
                if ($f.full_path -and (Test-Path $f.full_path)) {
                    Remove-Item -Force $f.full_path -ErrorAction SilentlyContinue
                    Write-Log "Dropped flagged file from vault: $($f.path) ($($f.rule))"
                }
            }
        }
    }

    # Write SKIPPED_LARGE.md
    $slLines = @("# Skipped Large Files (> 50 MB)", "", "| Path | Size (MB) |", "| :--- | ---: |")
    if ($SkippedLarge.Count -eq 0) {
        $slLines += "| *(none)* | 0 |"
    } else {
        foreach ($s in $SkippedLarge) { $slLines += "| ``$($s.path)`` | $($s.size_mb) |" }
    }
    Set-Content -Path (Join-Path $VaultDir "SKIPPED_LARGE.md") -Value ($slLines -join "`n") -Encoding UTF8

    # Write SECRET_FINDINGS.md (never include matched text)
    $sfLines = @("# Secret Scan Findings", "", "> **Note:** Secret scanning is regex-based (plus gitleaks if installed) and can miss things. Always review this file before sharing or auditing.", "", "| Relative Path | Rule | Line |", "| :--- | :--- | ---: |")
    if ($SecretFindings.Count -eq 0) {
        $sfLines += "| *(none)* | — | — |"
    } else {
        foreach ($f in ($SecretFindings | Sort-Object path, line -Unique)) {
            $sfLines += "| ``$($f.path)`` | ``$($f.rule)`` | $($f.line) |"
        }
    }
    Set-Content -Path (Join-Path $VaultDir "SECRET_FINDINGS.md") -Value ($sfLines -join "`n") -Encoding UTF8

    # Build MANIFEST.json across all enabled skill roots
    $Manifest = @()
    $OriginCounts = @{}
    foreach ($root in $Roots) {
        if (-not $root.enabled -or $root.kind -eq "rules") { continue }
        $OriginCounts[$root.id] = 0
        $baseDir = Join-Path $VaultPath $root.vault_rel
        if (-not (Test-Path $baseDir)) { continue }
        $skillFiles = Get-ChildItem -Path $baseDir -Recurse -Filter "SKILL.md" -File -ErrorAction SilentlyContinue
        foreach ($sf in $skillFiles) {
            $skillDir = $sf.Directory
            $relSkill = $skillDir.FullName.Substring($VaultPath.Length).TrimStart('\', '/') -replace '\\', '/'
            $rawText = Get-Content -Path $sf.FullName -Raw -Encoding UTF8 -ErrorAction SilentlyContinue
            $sName = $skillDir.Name
            $sDesc = ""
            if ($rawText -match "(?s)^---\s*\r?\n(.*?)\r?\n---") {
                $fm = $Matches[1]
                if ($fm -match "(?m)^name:\s*(.+)$") { $sName = $Matches[1].Trim().Trim('"', "'") }
                if ($fm -match "(?m)^description:\s*(.+)$") { $sDesc = $Matches[1].Trim().Trim('"', "'") }
            }
            $allFiles = Get-ChildItem -Path $skillDir.FullName -Recurse -File -ErrorAction SilentlyContinue
            $totalBytes = ($allFiles | Measure-Object -Property Length -Sum).Sum
            if ($null -eq $totalBytes) { $totalBytes = 0 }
            $hash = (Get-FileHash -Path $sf.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
            $Manifest += [PSCustomObject]@{
                name          = $sName
                origin_id     = $root.id
                relative_path = $relSkill
                description   = $sDesc
                file_count    = $allFiles.Count
                total_bytes   = [int64]$totalBytes
                sha256        = $hash
                last_modified = $sf.LastWriteTimeUtc.ToString("o")
            }
            $OriginCounts[$root.id]++
        }
    }

    $ManifestSorted = $Manifest | Sort-Object origin_id, name, relative_path
    $ManifestSorted | ConvertTo-Json -Depth 4 | Set-Content -Path (Join-Path $VaultDir "MANIFEST.json") -Encoding UTF8

    # Build DUPLICATES.md (same name across origins with differing hashes)
    $dupLines = @("# Duplicate Skill Names Across Origins (Differing Hashes)", "", "| Skill Name | Origins & Hashes |", "| :--- | :--- |")
    $dupCount = 0
    $byName = $ManifestSorted | Group-Object name
    foreach ($grp in $byName) {
        $distinctHashes = ($grp.Group | Select-Object -ExpandProperty sha256 -Unique)
        $distinctOrigins = ($grp.Group | Select-Object -ExpandProperty origin_id -Unique)
        if ($distinctOrigins.Count -gt 1 -and $distinctHashes.Count -gt 1) {
            $dupCount++
            $detail = ($grp.Group | ForEach-Object { "``$($_.origin_id)``: ``$($_.sha256.Substring(0,8))``" }) -join "; "
            $dupLines += "| ``$($grp.Name)`` | $detail |"
        }
    }
    if ($dupCount -eq 0) { $dupLines += "| *(none)* | — |" }
    Set-Content -Path (Join-Path $VaultDir "DUPLICATES.md") -Value ($dupLines -join "`n") -Encoding UTF8

    # Build vault\README.md
    $uniqueNames = ($ManifestSorted | Select-Object -ExpandProperty name -Unique).Count
    $readmeLines = @(
        "# Antigravity Skills Vault",
        "",
        "One-way read-only mirror of local Antigravity skills.",
        "",
        "> **Security Notice:** Secret scanning in ``scripts/scan-secrets.ps1`` is regex-based (plus ``gitleaks`` if installed) and can miss secrets. Please review [SECRET_FINDINGS.md](SECRET_FINDINGS.md) regularly.",
        "",
        "## Counts by Origin",
        "",
        "- **Total skill entries:** $($ManifestSorted.Count)",
        "- **Unique skill names:** $uniqueNames",
        "- **Cross-origin differing duplicates:** $dupCount",
        "",
        "| Origin ID | Skill Count |",
        "| :--- | ---: |"
    )
    foreach ($k in ($OriginCounts.Keys | Sort-Object)) {
        $readmeLines += "| ``$k`` | $($OriginCounts[$k]) |"
    }
    $readmeLines += @("", "## Skills Index", "", "| Name | Origin | Description |", "| :--- | :--- | :--- |")
    foreach ($m in $ManifestSorted) {
        $d = ($m.description -replace '\|', '\\|' -replace '\r?\n', ' ')
        if ($d.Length -gt 120) { $d = $d.Substring(0, 117) + "..." }
        $readmeLines += "| ``$($m.name)`` | ``$($m.origin_id)`` | $d |"
    }
    Set-Content -Path (Join-Path $VaultDir "README.md") -Value ($readmeLines -join "`n") -Encoding UTF8

    # Re-discover unlisted roots in live mode only
    if (-not $TestMode) {
        $knownPaths = @($Roots | ForEach-Object { $_.path.TrimEnd('\').ToLowerInvariant() })
        $searchBases = @("$env:USERPROFILE\.gemini\config", "$env:USERPROFILE\.agents")
        $unlisted = @()
        foreach ($sb in $searchBases) {
            if (-not (Test-Path $sb)) { continue }
            Get-ChildItem -Path $sb -Recurse -Filter "SKILL.md" -File -ErrorAction SilentlyContinue | ForEach-Object {
                $parentSkillsDir = $_.Directory.Parent.FullName.TrimEnd('\')
                $low = $parentSkillsDir.ToLowerInvariant()
                $isKnown = $false
                foreach ($kp in $knownPaths) {
                    if ($low -eq $kp -or $low.StartsWith($kp + "\")) { $isKnown = $true; break }
                }
                if (-not $isKnown -and $unlisted -notcontains $parentSkillsDir) {
                    $unlisted += $parentSkillsDir
                }
            }
        }
        if ($unlisted.Count -gt 0) {
            $nrFile = Join-Path $VaultDir "NEW_ROOTS_FOUND.md"
            $existingNr = if (Test-Path $nrFile) { Get-Content $nrFile -Raw } else { "# New Unlisted Skill Roots Found`n`n" }
            foreach ($u in $unlisted) {
                if ($existingNr -notmatch [regex]::Escape($u)) {
                    Add-Content -Path $nrFile -Value "- ``$u`` (detected $((Get-Date).ToString('yyyy-MM-dd HH:mm')))" -Encoding UTF8
                    Write-Log "New unlisted root discovered (not synced): $u"
                }
            }
        }
    }

    # Compare with previous commit (safe on empty repo with no HEAD)
    $prevMap = @{}
    $hasHead = $false
    $oldEAP = $ErrorActionPreference
    $ErrorActionPreference = "Continue"
    $null = & git -C $VaultPath rev-parse --verify HEAD 2>$null
    if ($LASTEXITCODE -eq 0) {
        $hasHead = $true
        $prevJson = (& git -C $VaultPath show HEAD:vault/MANIFEST.json 2>$null) -join "`n"
        if ($LASTEXITCODE -eq 0 -and $prevJson) {
            $prevItems = $prevJson | ConvertFrom-Json -ErrorAction SilentlyContinue
            foreach ($pi in $prevItems) { $prevMap[$pi.relative_path] = $pi }
        }
    }
    $ErrorActionPreference = $oldEAP

    $currMap = @{}
    foreach ($ci in $ManifestSorted) { $currMap[$ci.relative_path] = $ci }

    $addedNames = @()
    $modNames = @()
    $remNames = @()
    foreach ($k in $currMap.Keys) {
        if (-not $prevMap.ContainsKey($k)) { $addedNames += $currMap[$k].name }
        elseif ($prevMap[$k].sha256 -ne $currMap[$k].sha256) { $modNames += $currMap[$k].name }
    }
    foreach ($k in $prevMap.Keys) {
        if (-not $currMap.ContainsKey($k)) { $remNames += $prevMap[$k].name }
    }

    # Stage all and run pre-commit staged secret scan
    git -C $VaultPath add -A
    $stagedScan = & $ScanScript -VaultPath $VaultPath -StagedOnly -JsonOutput
    if ($LASTEXITCODE -eq 2) {
        Write-Log "ABORT: Staged files failed secret scan! Unstaging."
        git -C $VaultPath reset | Out-Null
        if ($stagedScan) {
            $sItems = $stagedScan | ConvertFrom-Json
            if ($sItems -isnot [System.Array]) { $sItems = @($sItems) }
            $sfAppend = $sItems | ForEach-Object { "| ``$($_.path)`` | ``$($_.rule)`` (STAGED ABORT) | $($_.line) |" }
            Add-Content -Path (Join-Path $VaultDir "SECRET_FINDINGS.md") -Value ($sfAppend -join "`n") -Encoding UTF8
        }
        throw "Commit aborted due to staged secret findings."
    }

    $status = git -C $VaultPath status --porcelain
    if ($status) {
        $sampleNames = @($addedNames + $modNames + $remNames | Select-Object -Unique -First 15)
        $suffix = if ($sampleNames.Count -gt 0) { ": " + ($sampleNames -join ", ") } else { "" }
        $msg = "sync: +$($addedNames.Count) added, ~$($modNames.Count) modified, -$($remNames.Count) removed$suffix"
        git -C $VaultPath commit -m $msg | Out-Null
        $headSha = (git -C $VaultPath rev-parse --short HEAD).Trim()
        Write-Log "Committed $headSha -> $msg"
        Write-Output "COMMITTED $headSha : $msg"
    } else {
        Write-Log "No changes detected."
        Write-Output "NO_CHANGES"
    }

    # Push if remote exists and -NoPush is not set
    if (-not $NoPush) {
        $oldEAP = $ErrorActionPreference
        $ErrorActionPreference = "Continue"
        $remoteUrl = (& git -C $VaultPath remote get-url origin 2>$null)
        if ($LASTEXITCODE -eq 0 -and $remoteUrl) {
            $ahead = (& git -C $VaultPath rev-list --count "@{u}..HEAD" 2>$null)
            $needsPush = ($LASTEXITCODE -ne 0) -or ([int]$ahead -gt 0)
            if ($needsPush) {
                $pushed = $false
                for ($attempt = 1; $attempt -le 3; $attempt++) {
                    & git -C $VaultPath push -u origin main 2>&1 | Out-Null
                    if ($LASTEXITCODE -eq 0) {
                        $pushed = $true
                        Write-Log "Pushed to origin main (attempt $attempt)."
                        Write-Output "PUSHED_OK"
                        break
                    }
                    Start-Sleep -Seconds 2
                }
                if (-not $pushed) {
                    Write-Log "Push failed after 3 attempts; commits remain local for next run."
                    Write-Output "PUSH_DEFERRED"
                }
            }
        }
        $ErrorActionPreference = $oldEAP
    }
} finally {
    Remove-Item -Force $LockFile -ErrorAction SilentlyContinue
}
