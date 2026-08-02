# Troubleshooting

## The application does not start

- Confirm that the archive was fully extracted.
- Keep all files from the release folder together.
- Confirm that your Windows installation is 64-bit.
- Review antivirus quarantine history.
- Download the release again and verify its SHA-256 checksum.

## A file cannot be opened

- Confirm that the recording format is supported.
- Confirm that the file is not currently being written by another program.
- Copy the recording to a local drive before analysis.
- Check that sufficient free disk space is available.

## Processing is slow

- Close other memory-intensive applications.
- Use a local SSD rather than a network drive.
- Process a shorter recording for initial verification.
- Long recordings may create sizeable intermediate and exported files.

## A plot appears empty

- Confirm that the selected recording contains valid samples.
- Verify the configured sample rate.
- Check whether conversion coefficients exist in the metadata.
- Reopen the recording without optional detrending or conversion.

## CSV export is very large

Text CSV output is substantially larger than compressed binary input. Ensure
that the destination drive has enough free space before exporting.
