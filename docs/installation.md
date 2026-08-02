# Installation

## Download

Download the desired release asset from the repository's GitHub Releases page:

```text
GeoBlast-vX.Y.Z-Windows-x64.zip
Sensidence-Converter-vX.Y.Z-Windows-x64.zip
```

## Verify the Checksum

In PowerShell:

```powershell
Get-FileHash ".\GeoBlast-vX.Y.Z-Windows-x64.zip" -Algorithm SHA256
Get-FileHash ".\Sensidence-Converter-vX.Y.Z-Windows-x64.zip" -Algorithm SHA256
```

Compare the output with `SHA256SUMS.txt` from the same release.

## Extract and Run

1. Right-click the downloaded ZIP.
2. Select **Extract All**.
3. Open the extracted folder.
4. Run the executable.

Do not run the application directly from inside the ZIP archive.

## Windows SmartScreen

Unsigned applications may trigger a Windows SmartScreen warning. Verify the
checksum and confirm that the file was downloaded from the official repository
release page.

Do not disable Microsoft Defender or other security software.

## Uninstall

The applications are portable unless a later release explicitly states
otherwise. To uninstall a portable release, close the application and remove
its extracted folder.
