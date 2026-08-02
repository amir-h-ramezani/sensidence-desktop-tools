param(
    [string]$Version = "1.0.0",
    [string]$Repository = "amir-h-ramezani/sensidence-desktop-tools",
    [string]$AssetDirectory = "C:\Users\amihousein\Desktop\sensidence\release-assets",
    [switch]$Publish
)

$ErrorActionPreference = "Stop"

$Tag = "v$Version"
$GeoBlastZip = Join-Path $AssetDirectory "GeoBlast-v$Version-Windows-x64.zip"
$ConverterZip = Join-Path $AssetDirectory "Sensidence-Converter-v$Version-Windows-x64.zip"
$Checksums = Join-Path $AssetDirectory "SHA256SUMS.txt"
$Notes = Join-Path (Split-Path $PSScriptRoot -Parent) "RELEASE_NOTES.md"

foreach ($File in @($GeoBlastZip, $ConverterZip, $Checksums, $Notes)) {
    if (-not (Test-Path $File -PathType Leaf)) {
        throw "Required file not found: $File"
    }
}

$Arguments = @(
    "release", "create", $Tag,
    $GeoBlastZip,
    $ConverterZip,
    $Checksums,
    "--repo", $Repository,
    "--title", "Sensidence Desktop Tools $Tag",
    "--notes-file", $Notes
)

if (-not $Publish) {
    $Arguments += "--draft"
}

& gh @Arguments

if ($LASTEXITCODE -ne 0) {
    throw "GitHub release creation failed."
}

if ($Publish) {
    Write-Host "Published release $Tag."
} else {
    Write-Host "Created draft release $Tag. Review it on GitHub before publishing."
}
