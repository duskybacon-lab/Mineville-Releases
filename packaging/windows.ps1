# SPDX-License-Identifier: MIT
$ErrorActionPreference = 'Stop'
Set-Location "$PSScriptRoot/.."
$url = 'https://github.com/duskybacon-lab/Mineville-Releases/releases/download/v5.0.1-beta/Mineville-Windows.zip'
$hash = '7ef7ffdd7544ab49a68e5766601ba9726fa3bee6d5be214e5012b5dece0f3c9e'
if (Test-Path input) { throw 'Build in a clean checkout' }
New-Item -ItemType Directory input | Out-Null
Invoke-WebRequest -Uri $url -OutFile input/windows.zip
if ((Get-FileHash input/windows.zip).Hash -ne $hash) { throw 'Wrong Windows archive' }
Expand-Archive input/windows.zip -DestinationPath input
Set-Content input/Mineville/release-source.txt 'duskybacon-lab/Mineville-Releases' -Encoding ascii -NoNewline
$compiler = "${env:ProgramFiles(x86)}\Inno Setup 6\ISCC.exe"
if (!(Test-Path $compiler)) { $compiler = (Get-Command ISCC.exe).Source }
& $compiler packaging/Mineville.iss
if ($LASTEXITCODE -ne 0) { throw 'Inno Setup failed' }

# Exercise the exact installer on an ephemeral GitHub-hosted runner only.
if ($env:GITHUB_ACTIONS -ne 'true') { return }
$game = Join-Path $env:LOCALAPPDATA 'Programs\Mineville'
function Run-Checked($exe, $flags) {
    $job = Start-Process -FilePath $exe -ArgumentList $flags -Wait -PassThru
    if ($job.ExitCode -ne 0) { throw "$exe failed with exit code $($job.ExitCode)" }
}
Run-Checked '.\out\Mineville-Setup.exe' '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /TASKS=desktopicon'
foreach ($file in 'Mineville.exe','Mineville.pck','online/cloudflared.exe','tools/ApplyUpdate.exe','release-source.txt') {
    if ((Get-FileHash "$game/$file").Hash -ne (Get-FileHash "input/Mineville/$file").Hash) { throw "Installed file mismatch: $file" }
}
foreach ($folder in 'Programs','DesktopDirectory') {
    $shortcut = Join-Path ([Environment]::GetFolderPath($folder)) 'Mineville.lnk'
    if (!(Test-Path $shortcut)) { throw "Missing $folder shortcut" }
}
$logPath = Join-Path $env:RUNNER_TEMP 'mineville-test.log'
Run-Checked "$game/Mineville.exe" ('--headless --quit-after 10 --log-file "' + $logPath + '"')
$log = Get-Content -LiteralPath $logPath -Raw
if ($log -notmatch 'Godot Engine' -or $log -match 'ERROR:') { throw $log }
$saves = Join-Path $env:APPDATA 'Godot/app_userdata/TerraGrid/worlds'
New-Item -Force -ItemType Directory $saves | Out-Null
Set-Content "$saves/test-world.txt" 'preserve'
Run-Checked "$game/unins000.exe" '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART'
if ((Test-Path "$game/Mineville.exe") -or (Get-Content "$saves/test-world.txt") -ne 'preserve') { throw 'Uninstall check failed' }
Write-Host 'Install, shortcuts, headless startup, removal and save preservation passed.'
