# Windows Terminal Configuration

Windows Terminal configuration matching the look and feel of [`.config/ghostty/config`](../ghostty/config), set up to launch ArchLinux (WSL) directly.

> [!NOTE]
> Make sure the `UDEV Gothic 35NF` font is installed on Windows.
> `defaultProfile` is set to `wsl.exe -d archlinux --cd ~` (GUID: `{f5ca0241-0d83-5c85-b1b8-44f56b837d7a}`).

## How to Apply (PowerShell)

For Microsoft Store installations of Windows Terminal:

```powershell
$wtSettings = "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json"
Copy-Item -Path ".\.config\windows-terminal\settings.json" -Destination $wtSettings -Force
```

_(To use a symlink instead, enable Windows Developer Mode or run `New-Item -ItemType SymbolicLink -Path $wtSettings -Target (Resolve-Path ".\.config\windows-terminal\settings.json") -Force` in an elevated PowerShell prompt. For Windows Terminal Preview use `Microsoft.WindowsTerminalPreview_8wekyb3d8bbwe`; for unpackaged installations use `$env:LOCALAPPDATA\Microsoft\Windows Terminal\settings.json`.)_
