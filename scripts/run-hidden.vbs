Option Explicit
Dim sh, cmd
Set sh = CreateObject("WScript.Shell")
cmd = "powershell.exe -NoProfile -NonInteractive -ExecutionPolicy Bypass -File ""C:\Users\Lenovo\Documents\skills-vault\scripts\periodic-sync.ps1"""
WScript.Quit sh.Run(cmd, 0, True)
