param(
    [string]$Version = "1.0.0",
    [string]$SourceRoot = "C:\Users\amihousein\Desktop\sensidence",
    [string]$OutputRoot = ""
)

$ErrorActionPreference = "Stop"

if ([string]::IsNullOrWhiteSpace($OutputRoot)) {
    $OutputRoot = Join-Path $SourceRoot "release-assets"
}

$GeoBlastSource = Join-Path $SourceRoot "GeoBlast"
$ConverterSource = Join-Path $SourceRoot "SensidenceConverter"

function Assert-RedistributableBuild {
    param(
        [Parameter(Mandatory = $true)]
        [string]$BuildDirectory,
        [Parameter(Mandatory = $true)]
        [string]$ApplicationName
    )

    if (-not (Test-Path $BuildDirectory -PathType Container)) {
        throw "$ApplicationName build directory not found: $BuildDirectory"
    }

    $Executables = Get-ChildItem $BuildDirectory -Recurse -File -Filter "*.exe"
    if (-not $Executables) {
        throw "No executable was found inside $BuildDirectory"
    }

    # Abort instead of accidentally publishing source code, recordings,
    # notebooks, build specifications, secrets, or customer exports.
    $ForbiddenExtensions = @(
        ".py", ".pyw", ".ipynb", ".spec",
        ".bin", ".npz", ".csv",
        ".env", ".pem", ".key", ".pfx", ".p12"
    )

    $ForbiddenNames = @(
        "analysis.py",
        "GeoBlast.py",
        "Sensidence Converter.py",
        "Converter.py",
        "credentials.json",
        "config.private.json"
    )

    $ForbiddenFiles = Get-ChildItem $BuildDirectory -Recurse -File | Where-Object {
        ($ForbiddenExtensions -contains $_.Extension.ToLowerInvariant()) -or
        ($ForbiddenNames -contains $_.Name)
    }

    if ($ForbiddenFiles) {
        $List = ($ForbiddenFiles.FullName -join [Environment]::NewLine)
        throw @"
Packaging stopped because potentially private files were found in:
$BuildDirectory

$List

Create a clean distribution directory containing only the executable and its
required runtime files, then run this script again.
"@
    }

    Write-Host "$ApplicationName build passed the public-release safety check."
    Write-Host "Executable(s):"
    $Executables | ForEach-Object { Write-Host "  $($_.FullName)" }
}

Assert-RedistributableBuild `
    -BuildDirectory $GeoBlastSource `
    -ApplicationName "GeoBlast"

Assert-RedistributableBuild `
    -BuildDirectory $ConverterSource `
    -ApplicationName "Sensidence Converter"

New-Item -ItemType Directory -Force -Path $OutputRoot | Out-Null

$GeoBlastStage = Join-Path $OutputRoot "GeoBlast-v$Version-Windows-x64"
$ConverterStage = Join-Path $OutputRoot "Sensidence-Converter-v$Version-Windows-x64"

Remove-Item $GeoBlastStage -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item $ConverterStage -Recurse -Force -ErrorAction SilentlyContinue

Copy-Item $GeoBlastSource $GeoBlastStage -Recurse
Copy-Item $ConverterSource $ConverterStage -Recurse

@"
GeoBlast v$Version

1. Extract the complete archive.
2. Keep all included files in the same folder.
3. Run the GeoBlast executable.
4. Verify the archive checksum before use.

This is a closed-source Windows distribution.
"@ | Set-Content -Encoding UTF8 (Join-Path $GeoBlastStage "README.txt")

@"
Sensidence Converter v$Version

1. Extract the complete archive.
2. Keep all included files in the same folder.
3. Run the converter executable.
4. Verify the archive checksum before use.

This is a closed-source Windows distribution.
"@ | Set-Content -Encoding UTF8 (Join-Path $ConverterStage "README.txt")

$GeoBlastZip = Join-Path $OutputRoot "GeoBlast-v$Version-Windows-x64.zip"
$ConverterZip = Join-Path $OutputRoot "Sensidence-Converter-v$Version-Windows-x64.zip"

Remove-Item $GeoBlastZip -Force -ErrorAction SilentlyContinue
Remove-Item $ConverterZip -Force -ErrorAction SilentlyContinue

Compress-Archive `
    -Path "$GeoBlastStage\*" `
    -DestinationPath $GeoBlastZip `
    -CompressionLevel Optimal

Compress-Archive `
    -Path "$ConverterStage\*" `
    -DestinationPath $ConverterZip `
    -CompressionLevel Optimal

$Checksums = @(
    Get-FileHash $GeoBlastZip -Algorithm SHA256
    Get-FileHash $ConverterZip -Algorithm SHA256
)

$ChecksumPath = Join-Path $OutputRoot "SHA256SUMS.txt"
$Checksums |
    ForEach-Object {
        "$($_.Hash.ToLowerInvariant())  $(Split-Path $_.Path -Leaf)"
    } |
    Set-Content -Encoding ASCII $ChecksumPath

Write-Host ""
Write-Host "Release assets created:"
Write-Host "  $GeoBlastZip"
Write-Host "  $ConverterZip"
Write-Host "  $ChecksumPath"
