# Sensidence Converter

Sensidence Converter is a Windows desktop application for parsing, viewing, and
exporting high-volume continuous sensor recordings.

## Core Workflow

1. Open or drag a supported binary file into the application.
2. Choose whether to view raw data, view converted data, or export directly.
3. Parse the recording in time-based chunks.
4. Inspect synchronized channel traces.
5. Navigate between chunks using the slider.
6. Review acquisition metadata.
7. Export the full recording to CSV.

## Large-File Strategy

The converter avoids treating the complete recording as a single visualization
unit. Data is processed in chunks and stored in intermediate compressed files,
which enables:

- Progressive loading
- Reduced plotting overhead
- Responsive navigation
- Streamed CSV export
- Lower peak memory pressure than a fully duplicated in-memory workflow

## Visualization

The interface displays four synchronized channels using PyQtGraph. Automatic
downsampling supports responsive visualization of dense time-series data.

Double-clicking a channel opens it in a separate interactive window.

## Conversion

When file metadata contains the required sensor sensitivity and input-range
values, raw integer counts can be converted to engineering units.

## Screenshot

![Sensidence Converter](../assets/converter-main.png)

## Notes

The public repository does not contain the proprietary binary decoder or
production conversion implementation.
