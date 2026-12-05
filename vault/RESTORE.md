# Restoring Antigravity Skills to a New Laptop

Run these commands in PowerShell on the target machine:

```powershell
git clone https://github.com/Tkute0401/antigravity-skills-vault.git
cd antigravity-skills-vault

# 1. Dry-run first (makes zero changes)
.\vault\RESTORE.ps1 -DryRun

# 2. Restore global & agent-home skills to %USERPROFILE%
.\vault\RESTORE.ps1

# 3. Optional: also restore workspace skills into a specific project folder
.\vault\RESTORE.ps1 -WorkspacePath "C:\path\to\your\workspace"
```

- Existing skill folders are **never** overwritten unless you pass `-Force` (which backs them up to `%USERPROFILE%\.gemini\config\skills_backup_<timestamp>` first).
- After running, **Restart Antigravity, then check the Customizations menu.**
