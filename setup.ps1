
# debloat windows
& ([scriptblock]::Create((irm "https://debloat.raphi.re/"))) -RunDefaults

# insall powershell y
winget install --id Microsoft.PowerShell --source winget

# Enable Dark Mode for Windows and Apps
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" `
  -Name "AppsUseLightTheme" -Value 0
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" `
  -Name "SystemUsesLightTheme" -Value 0

# Restart Explorer so it takes effect immediately
Stop-Process -Name explorer -Force
Start-Process explorer.exe
