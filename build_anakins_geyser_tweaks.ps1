param([string]$GameDir = $env:ONI_GAME_DIR)

$ErrorActionPreference = 'Stop'
if (-not $GameDir) { throw 'Pass -GameDir or set ONI_GAME_DIR.' }
$managed = Join-Path $GameDir 'OxygenNotIncluded_Data\Managed'
$compiler = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
$references = @('Assembly-CSharp.dll', 'Assembly-CSharp-firstpass.dll', '0Harmony.dll', 'netstandard.dll', 'UnityEngine.CoreModule.dll')
$arguments = @('/nologo', '/target:library', '/optimize+', "/out:$PSScriptRoot\mod\AnakinsGeyserTweaks.dll")
foreach ($reference in $references) {
    $file = Join-Path $managed $reference
    if (-not (Test-Path -LiteralPath $file)) { throw "Missing game assembly: $file" }
    $arguments += "/reference:$file"
}
$arguments += Join-Path $PSScriptRoot 'src\anakins_geyser_value_tweaks.cs'
& $compiler @arguments
if ($LASTEXITCODE -ne 0) { throw "Compilation failed: $LASTEXITCODE" }
Write-Output 'Built mod\AnakinsGeyserTweaks.dll'
