# Sensidence Desktop Tools

![Platform](https://img.shields.io/badge/Platform-Windows-blue)
![Python](https://img.shields.io/badge/Built%20with-Python%20%7C%20PyQt6-yellow)
![Distribution](https://img.shields.io/badge/Distribution-Closed%20Source-red)
![Status](https://img.shields.io/badge/Status-Portfolio%20Showcase-informational)

A public showcase and release repository for two Windows desktop applications
developed for high-volume sensor-data processing, visualization, conversion,
signal analysis, and reporting.

> **Source-code policy:** The production source code is not published because
> parts of the implementation are proprietary. This repository contains public
> documentation, sanitized screenshots, release notes, checksums, and compiled
> release packages only.

## Applications

### GeoBlast

GeoBlast is a desktop signal-analysis application for geophone and microphone
recordings.

Key capabilities:

- Opens supported binary, text, and NumPy data files
- Visualizes multi-channel velocity traces
- Computes displacement and acceleration
- Computes FFT and power spectral density
- Displays amplitude distributions
- Provides USBM RI 8507 / OSMRE-oriented visualization
- Supports STA/LTA-based event extraction from continuous recordings
- Uses background workers and multiprocessing for responsive analysis
- Exports processed data and multi-page PDF reports

![GeoBlast analysis view](assets/geoblast-analysis.png)

[Read the GeoBlast documentation](docs/geoblast.md)

### Sensidence Converter

Sensidence Converter is a high-volume binary-data viewer and conversion tool.

Key capabilities:

- Opens and parses continuous binary recordings
- Processes large files in time-based chunks
- Displays four synchronized sensor channels
- Supports interactive navigation across parsed chunks
- Shows acquisition metadata
- Converts raw channel counts using file metadata
- Exports complete recordings to CSV
- Supports drag-and-drop file loading
- Uses background processing to keep the GUI responsive

![Sensidence Converter](assets/converter-main.png)

[Read the Converter documentation](docs/converter.md)

## Architecture Overview

```text
Windows desktop interface
        │
        ├── PyQt6 event-driven GUI
        │
        ├── Background QThread workers
        │
        ├── Multiprocessing / process pools
        │
        ├── Chunked NumPy data processing
        │
        ├── Matplotlib / PyQtGraph visualization
        │
        └── CSV / NPZ / PDF export
```

See [Architecture and design decisions](docs/architecture.md).

## Downloads

Compiled applications are distributed through the repository's
**GitHub Releases** page rather than committed to Git history.

A release may contain:

```text
GeoBlast-v1.0.0-Windows-x64.zip
Sensidence-Converter-v1.0.0-Windows-x64.zip
SHA256SUMS.txt
```

Each release archive should contain the application folder produced by the
Windows build process, plus a short installation notice.

## Installation

1. Download the required ZIP file from GitHub Releases.
2. Verify its SHA-256 checksum.
3. Extract the ZIP file.
4. Run the application executable from the extracted folder.

See [Installation](docs/installation.md).

## System Requirements

Recommended baseline:

- Windows 10 or Windows 11, 64-bit
- 8 GB RAM minimum
- Additional memory for long, high-sample-rate recordings
- Sufficient free disk space for extracted chunks and exports
- GPU acceleration is optional and depends on the installed environment

## Security and Privacy

- Do not upload real customer recordings, device credentials, or confidential
  acquisition metadata to this repository.
- Screenshots in this repository are sanitized.
- Release files should be scanned before publication.
- SHA-256 checksums should accompany every release.
- Windows may display a SmartScreen warning for unsigned executables.

See [Security policy](SECURITY.md).

## Repository Structure

```text
sensidence-desktop-tools/
├── README.md
├── CHANGELOG.md
├── RELEASE_NOTES.md
├── SECURITY.md
├── LICENSE.md
├── .gitignore
├── assets/
├── docs/
└── scripts/
```

## Portfolio Context

This repository demonstrates experience in:

- Scientific desktop software
- Large-file and streaming data processing
- Parallel and concurrent Python
- Signal-processing workflows
- Interactive scientific visualization
- Desktop report generation
- Packaging Python applications for Windows

## Author

**Amir Hossein Ramezani**

- GitHub: [amir-h-ramezani](https://github.com/amir-h-ramezani)
- Email: ramezani.a.h.work@gmail.com

## Rights and Distribution

The software is closed-source. No source-code license is granted through this
repository. Binary distribution must be authorized by the applicable rights
holder. See [LICENSE.md](LICENSE.md).
