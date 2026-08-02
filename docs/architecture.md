# Architecture and Design Decisions

## Desktop Layer

Both applications use PyQt6 for the desktop interface and Qt's signal/slot
model for communication between the GUI and background workers.

## Concurrency

The applications use different concurrency mechanisms according to the task:

- `QThread` for long-running GUI-associated workers
- `multiprocessing` for CPU-heavy analysis isolated from the GUI process
- `ProcessPoolExecutor` for parallel chunk decoding
- Chunked iteration for large binary recordings

## Data Layer

NumPy is used for:

- Byte-level decoding
- Vectorized numerical conversion
- Time-axis generation
- FFT operations
- Statistical summaries
- Compressed NPZ intermediate files

## Visualization

- Matplotlib supports report-oriented scientific plots and PDF-ready figures.
- PyQtGraph supports high-density interactive time-series visualization.

## Export

The tools support a mixture of:

- CSV
- NPZ
- TXT
- PDF
- Image-based report assets

## Closed-Source Boundary

The public repository intentionally excludes:

- Binary decoding details
- Device-specific conversion logic
- Customer-specific rules
- Private report rules
- Internal coefficients
- Production source files
- Real customer data

The public documentation describes system behavior and engineering decisions
without publishing the proprietary implementation.
