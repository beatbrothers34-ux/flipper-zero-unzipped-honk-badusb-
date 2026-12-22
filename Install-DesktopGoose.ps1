# Visible Desktop Goose installer/launcher
$ErrorActionPreference = 'Stop'
$repoZip = Join-Path $env:TEMP 'DesktopGoose-repository.zip'
$desktop = [Environment]::GetFolderPath('Desktop')
$destination = Join-Path $desktop 'DesktopGoose'
$repoUrl = 'https://github.com/beatbrothers34-ux/flipper-zero-unzipped-honk-badusb-/archive/refs/heads/main.zip'

Write-Host 'Downloading Desktop Goose from GitHub...'
Invoke-WebRequest -Uri $repoUrl -OutFile $repoZip
Write-Host 'Extracting files to your Desktop...'
New-Item -ItemType Directory -Path $destination -Force | Out-Null
Expand-Archive -LiteralPath $repoZip -DestinationPath $destination -Force

$exe = Get-ChildItem -LiteralPath $destination -Filter 'GooseDesktop.exe' -File -Recurse | Select-Object -First 1
if (-not $exe) {
    throw 'GooseDesktop.exe was not found. Check that the executable is present in the GitHub repository.'
}

Write-Host 'Launching Desktop Goose. You can close it with Close Goose.bat.'
Start-Process -FilePath $exe.FullName
