$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
New-Item -ItemType Directory -Force dist | Out-Null
$compiler = Join-Path $env:WINDIR 'Microsoft.NET/Framework64/v4.0.30319/csc.exe'
$output = 'dist/OBSChzzk-Setup.exe'
$refs = @('/reference:System.Windows.Forms.dll','/reference:System.Drawing.dll','/reference:System.Net.Http.dll','/reference:System.Web.Extensions.dll')
& $compiler /nologo /target:winexe /platform:x64 /optimize+ /win32manifest:app.manifest /win32icon:assets/logo.ico /resource:assets/logo.ico,OBSChzzk.Icon /resource:assets/logo.png,OBSChzzk.Logo "/out:$output" @refs Installer.cs
if ($LASTEXITCODE -ne 0) { throw 'Compile failed' }
$hash = (Get-FileHash $output -Algorithm SHA256).Hash.ToLowerInvariant()
[IO.File]::WriteAllText((Join-Path $PWD 'dist/SHA256SUMS.txt'), "$hash  OBSChzzk-Setup.exe`n")
Write-Host "Built: $output"
