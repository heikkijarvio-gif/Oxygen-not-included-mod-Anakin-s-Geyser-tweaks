param([string]$GameDir = $env:ONI_GAME_DIR)

$ErrorActionPreference = 'Stop'
if (-not $GameDir) { throw 'Pass -GameDir or set ONI_GAME_DIR.' }
$managed = Join-Path $GameDir 'OxygenNotIncluded_Data\Managed'
$compiler = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
$references = @('Assembly-CSharp.dll', 'Assembly-CSharp-firstpass.dll', '0Harmony.dll', 'netstandard.dll', 'UnityEngine.CoreModule.dll')
$buildDir = Join-Path $PSScriptRoot 'bin'
New-Item -ItemType Directory -Force $buildDir | Out-Null
$output = Join-Path $buildDir 'AnakinsGeyserTweaks.dll'
$arguments = @('/nologo', '/target:library', '/optimize+', "/out:$output")
foreach ($reference in $references) {
    $file = Join-Path $managed $reference
    if (-not (Test-Path -LiteralPath $file)) { throw "Missing game assembly: $file" }
    $arguments += "/reference:$file"
}
$arguments += Join-Path $PSScriptRoot 'src\anakins_geyser_value_tweaks.cs'
& $compiler @arguments
if ($LASTEXITCODE -ne 0) { throw "Compilation failed: $LASTEXITCODE" }
$versionLine = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'mod\mod_info.yaml') |
    Where-Object { $_ -match '^version:\s*\S+' } | Select-Object -First 1
if (-not $versionLine) { throw 'Missing version in mod_info.yaml.' }
$version = ($versionLine -replace '^version:\s*', '').Trim()
if ($version -notmatch '^\d+\.\d+\.\d+$') { throw "Invalid mod version: $version" }
$modDir = Join-Path $PSScriptRoot 'mod'
$versioned = Join-Path $modDir ("AnakinsGeyserTweaks_v{0}.dll" -f $version)
Get-ChildItem -LiteralPath $modDir -Filter 'AnakinsGeyserTweaks_v*.dll' |
    Where-Object { $_.FullName -ne $versioned } | ForEach-Object {
        Move-Item -LiteralPath $_.FullName -Destination (Join-Path $buildDir ("previous_{0}_{1}" -f [guid]::NewGuid(), $_.Name))
    }
Copy-Item -LiteralPath $output -Destination $versioned -Force
Write-Output "Built $versioned"
