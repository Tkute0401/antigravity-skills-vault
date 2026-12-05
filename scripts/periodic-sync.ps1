param(
    [string]$VaultPath = "C:\Users\Lenovo\Documents\skills-vault"
)

$ErrorActionPreference = "Stop"
$LogFile = Join-Path $VaultPath "vault\logs\sync.log"
$SyncScript = Join-Path $VaultPath "scripts\sync-skills.ps1"

Add-Type -TypeDefinition @"
using System;
using System.Runtime.InteropServices;
public class PowerCheck {
    [StructLayout(LayoutKind.Sequential)]
    public struct SYSTEM_POWER_STATUS {
        public byte ACLineStatus;
        public byte BatteryFlag;
        public byte BatteryLifePercent;
        public byte SystemStatusFlag;
        public uint BatteryLifeTime;
        public uint BatteryFullLifeTime;
    }
    [DllImport("kernel32.dll")]
    public static extern bool GetSystemPowerStatus(out SYSTEM_POWER_STATUS lpSystemPowerStatus);
}
"@ -ErrorAction SilentlyContinue

$status = New-Object PowerCheck+SYSTEM_POWER_STATUS
if ([PowerCheck]::GetSystemPowerStatus([ref]$status)) {
    # ACLineStatus == 0 means on battery; BatteryFlag != 128 means battery present
    if ($status.ACLineStatus -eq 0 -and $status.BatteryFlag -ne 128 -and $status.BatteryLifePercent -lt 20) {
        $ts = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
        Add-Content -Path $LogFile -Value "[$ts] [PERIODIC] Skipped: laptop on battery at $($status.BatteryLifePercent)% (< 20%)." -Encoding UTF8 -ErrorAction SilentlyContinue
        exit 0
    }
}

& powershell.exe -NoProfile -NonInteractive -ExecutionPolicy Bypass -File $SyncScript -VaultPath $VaultPath
