# Antigravity Skills Vault

A private, one-way, read-only Git mirror of all local Antigravity skills, plugins, and global rules. It updates passively in the background whenever a skill is installed, edited, or deleted, and can restore your full setup onto a new Windows machine.

- **Local Vault Path:** `C:\Users\Lenovo\Documents\skills-vault`
- **Remote Repository (Private):** `https://github.com/Tkute0401/antigravity-skills-vault.git`
- **Full Skills Index:** [vault/README.md](vault/README.md)
- **Setup & Audit Report:** [vault/SETUP_REPORT.md](vault/SETUP_REPORT.md)
- **Restore Guide:** [vault/RESTORE.md](vault/RESTORE.md)

---

## Repository Layout

```text
skills-vault/
├── .gitattributes
├── .gitignore
├── README.md                          # Setup & operations guide (this file)
├── scripts/
│   ├── scan-secrets.ps1               # Regex + optional gitleaks secret scanner
│   ├── sync-skills.ps1                # One-way robocopy mirror, manifest builder, git commit & push
│   ├── watch-skills.ps1               # FileSystemWatcher with 90s debounce
│   └── periodic-sync.ps1              # 30-min safety-net sync (skips on battery < 20%)
└── vault/
    ├── roots.json                     # Configured skill roots (enabled/disabled)
    ├── MANIFEST.json                  # Machine-readable inventory (hashes, counts, sizes)
    ├── README.md                      # Generated counts + searchable skills table
    ├── DUPLICATES.md                  # Same-name skills across origins with differing hashes
    ├── SECRET_FINDINGS.md             # Files excluded by secret scan (paths/rules only, no values)
    ├── SKIPPED_LARGE.md               # Files > 50 MB excluded from the vault
    ├── RESTORE.ps1                    # New-machine restore script
    ├── RESTORE.md                     # Quick-start restore commands
    ├── SETUP_REPORT.md                # Initial setup & verification report
    ├── global/skills/                 # Mirror of %USERPROFILE%\.gemini\config\skills
    ├── global/plugins/                # Mirror of %USERPROFILE%\.gemini\config\plugins
    ├── workspace-digital-supremacy/   # Mirror of Digital Supremacy\skills
    └── rules/GEMINI.md                # Mirror of %USERPROFILE%\.gemini\GEMINI.md
```

---

## How Passive Sync Works

Two Windows Scheduled Tasks run under your current user account (no administrator privileges required):

1. **`SkillsVault-Watcher`** (at logon, auto-restarts on failure):
   - Runs `scripts/watch-skills.ps1` hidden.
   - Monitors all enabled roots in `vault/roots.json` via `FileSystemWatcher`.
   - Waits **90 seconds** after the last file event (debounce), then runs `scripts/sync-skills.ps1`.
2. **`SkillsVault-Periodic`** (every 30 minutes):
   - Runs `scripts/periodic-sync.ps1` hidden.
   - Skips execution if the laptop is running on battery below **20%**.
   - Catches any missed changes, scans for unlisted skill roots (recording them in `vault/NEW_ROOTS_FOUND.md` without syncing), and pushes any local commits that were deferred while offline.

### Verify Passive Sync

```powershell
# Check task states
Get-ScheduledTask SkillsVault-*

# Check latest commits
git -C C:\Users\Lenovo\Documents\skills-vault log -5 --oneline

# View sync logs
Get-Content C:\Users\Lenovo\Documents\skills-vault\vault\logs\sync.log -Tail 30
```

### Disable or Remove Scheduled Tasks

```powershell
Unregister-ScheduledTask -TaskName SkillsVault-* -Confirm:$false
```

---

## Manual Sync & Testing

Run a manual sync anytime (read-only with respect to live skill folders):

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "C:\Users\Lenovo\Documents\skills-vault\scripts\sync-skills.ps1"
```

Run a dry/local sync without pushing:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "C:\Users\Lenovo\Documents\skills-vault\scripts\sync-skills.ps1" -NoPush
```

---

## Managing Skill Roots (`vault/roots.json`)

Edit `vault/roots.json` to enable or disable roots:

- **Enabled by default:** `global-skills`, `global-plugins`, `agents-home`, `digital-supremacy`, `digital-supremacy-agents`, `digital-supremacy-agent`, `global-rules-gemini-md`.
- **Disabled by default:**
  - `legacy-skills` (`%USERPROFILE%\.gemini\antigravity\skills` — Windows Junction to `.gemini\config\skills`, already mirrored by `global-skills`).
  - Optional discovered workspaces: `opt-ppt`, `opt-twe-lp`, `opt-whatsapp`. Set `"enabled": true` to include them.

---

## Secret Safety

`scripts/scan-secrets.ps1` runs **before every commit** on both incoming mirrored files and staged Git changes:

- Scans for private key blocks, Google/Groq/OpenRouter/OpenAI/AWS keys, GitHub/Slack tokens, JWTs, Bearer headers, and secret assignments (plus `gitleaks` if installed).
- Flagged files are **excluded from the vault and never committed**.
- Findings are logged in [vault/SECRET_FINDINGS.md](vault/SECRET_FINDINGS.md) as `relative path | rule | line` — **never** the matched text.
- Because the scanner is regex-based, it can miss novel or encoded secrets; review [vault/SECRET_FINDINGS.md](vault/SECRET_FINDINGS.md) regularly.

---

## Restoring to a New Machine

See [vault/RESTORE.md](vault/RESTORE.md) for the exact steps:

```powershell
git clone https://github.com/Tkute0401/antigravity-skills-vault.git
cd antigravity-skills-vault

# Preview changes without modifying anything
.\vault\RESTORE.ps1 -DryRun

# Restore global skills, plugins, and rules to %USERPROFILE%
.\vault\RESTORE.ps1

# Optional: also restore workspace skills into a project folder
.\vault\RESTORE.ps1 -WorkspacePath "C:\path\to\your\workspace"
```

- Existing skill folders are **never** overwritten unless `-Force` is passed (which backs them up to `%USERPROFILE%\.gemini\config\skills_backup_<timestamp>` first).
- After restoring, **restart Antigravity** and check the **Customizations** menu.

---

## Setting Up on a Fresh Machine from Scratch (If Rebuilding)

1. Ensure **Git for Windows** is installed (`git --version`).
2. Clone this private repo to `C:\Users\Lenovo\Documents\skills-vault` (outside any other Git workspace).
3. Set local Git author config (keeps global Git config untouched):
   ```powershell
   git -C C:\Users\Lenovo\Documents\skills-vault config --local user.name "skills-vault-bot"
   git -C C:\Users\Lenovo\Documents\skills-vault config --local user.email "skills-vault@localhost"
   ```
4. Register the two user-level scheduled tasks:
   ```powershell
   $act1 = New-ScheduledTaskAction -Execute "powershell.exe" -Argument "-NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File `"C:\Users\Lenovo\Documents\skills-vault\scripts\watch-skills.ps1`""
   $trg1 = New-ScheduledTaskTrigger -AtLogOn -User $env:USERNAME
   $set1 = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -RestartCount 3 -RestartInterval (New-TimeSpan -Minutes 1) -ExecutionTimeLimit (New-TimeSpan -Days 365)
   Register-ScheduledTask -TaskName "SkillsVault-Watcher" -Action $act1 -Trigger $trg1 -Settings $set1 -Force

   $act2 = New-ScheduledTaskAction -Execute "powershell.exe" -Argument "-NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File `"C:\Users\Lenovo\Documents\skills-vault\scripts\periodic-sync.ps1`""
   $trg2 = New-ScheduledTaskTrigger -Once -At (Get-Date).AddMinutes(1) -RepetitionInterval (New-TimeSpan -Minutes 30)
   $set2 = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries
   Register-ScheduledTask -TaskName "SkillsVault-Periodic" -Action $act2 -Trigger $trg2 -Settings $set2 -Force

   Start-ScheduledTask -TaskName "SkillsVault-Watcher"
   ```
