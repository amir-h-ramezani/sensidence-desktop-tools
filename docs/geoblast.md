# GeoBlast

GeoBlast is a Windows desktop application for inspecting, processing, and
reporting multi-channel vibration and acoustic recordings.

## Main Workflow

1. Select a supported recording from the integrated file browser.
2. Choose whether the signal should be detrended.
3. Run analysis in a background process.
4. Review time-domain and frequency-domain results.
5. Export processed data or generate a PDF report.

## Supported Analysis Views

- Velocity trace
- Displacement trace
- Acceleration trace
- Fast Fourier Transform
- Power spectral density
- Amplitude distribution
- USBM RI 8507 / OSMRE-oriented chart

## Continuous-Recording Workflow

For supported continuous binary files, GeoBlast can run STA/LTA event
extraction using configurable parameters:

- Sample rate
- Short-term average duration
- Long-term average duration
- Trigger-on threshold
- Trigger-off threshold
- Pre-event duration
- Post-event duration

Extracted events are saved as compressed NumPy files with associated timing
information.

## Responsiveness

Heavy calculations are isolated from the main GUI through background threads
and child processes. This prevents long-running analysis from freezing the
desktop interface.

## Export

GeoBlast supports:

- Processed data export
- Multi-page PDF reports
- Plot image generation
- Event extraction to NPZ

## Screenshot

![GeoBlast analysis](../assets/geoblast-analysis.png)

## Notes

The public repository does not contain the proprietary parser or production
analysis implementation.
