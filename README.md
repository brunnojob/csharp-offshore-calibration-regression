# Calibration Regression | Offshore transmitter verification

![The console reduces an as-found 0–250 bar hydraulic pressure sweep and highlights a point above the illustrative fit-residual threshold.](assets/demo.gif)

[![Build](https://github.com/brunnojob/csharp-offshore-calibration-regression/actions/workflows/release.yml/badge.svg?branch=main)](https://github.com/brunnojob/csharp-offshore-calibration-regression/actions/workflows/release.yml) [![Release](https://img.shields.io/github/v/release/brunnojob/csharp-offshore-calibration-regression)](https://github.com/brunnojob/csharp-offshore-calibration-regression/releases/latest) [![License](https://img.shields.io/github/license/brunnojob/csharp-offshore-calibration-regression)](LICENSE) [![Language](https://img.shields.io/github/languages/top/brunnojob/csharp-offshore-calibration-regression?label=language)](https://github.com/brunnojob/csharp-offshore-calibration-regression)

Fit offshore transmitter calibration data with weighted least squares and report slope uncertainty, residuals and corrected readings. [Open the project site](https://brunnojob.github.io/csharp-offshore-calibration-regression/)

## Quick Start (Zero Install — 1 Command)

**Linux / macOS (x64 or arm64)**

```sh
curl -fsSL https://raw.githubusercontent.com/brunnojob/csharp-offshore-calibration-regression/main/run.sh | sh
```

**Windows (x64 PowerShell)**

```powershell
irm https://raw.githubusercontent.com/brunnojob/csharp-offshore-calibration-regression/main/run.ps1 | iex
```

Each launcher downloads the platform archive and its SHA-256 checksum, executes in a temporary directory and removes the directory on exit. Releases bundle a self-contained, single-file .NET 8 executable.

## Offshore and E&I use cases

- Review an as-found transmitter calibration in a workshop or offshore E&I campaign.
- Flag irregular points for a repeat measurement and compare offset and span across calibrations.

The replay uses synthetic records and illustrative thresholds for training and diagnostics.

## CLI reference

| Argument | Behavior |
| --- | --- |
| --demo | Replay the built-in offshore scenario with timed, color-coded terminal output. |
| --demo --fast | Run the same scenario without replay delays. |
| --help | Print command usage. |
| No flags | Read commands or records from stdin. The download launcher defaults to demo mode. |
| --self-test | Run the existing engineering self-tests. |

Run the binary with no flags to read headerless reference,measured,sigma CSV from stdin. Use at least three points, positive sigma and consistent engineering units.

On Linux or macOS, replay your own input through the published binary in one command.

```sh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/brunnojob/csharp-offshore-calibration-regression/main/run.sh)" -- --stdin < input.txt
```

## Architecture

A .NET 8 CLI parses finite reference, measured and uncertainty values, weights each point by inverse variance, and reports fit uncertainty and residuals. The input mode emits a JSON fit summary and corrected values.

## Build from source

```sh
dotnet run -- --self-test
dotnet run < examples/input.txt
```

## Project notes

[View execution evidence](https://brunnojob.github.io/devstart-lab/proofs/csharp-offshore-calibration-regression/)

Fit transmitter calibration curves with weighted least squares and report residuals and slope uncertainty.

```sh
dotnet run -- --self-test
dotnet run < examples/input.txt
```

Offline engineering analysis. Installation-specific limits and source records determine the result; this program does not operate equipment.

MIT. Built by [brunnodev](https://brunnodev.store).

## Execution proof

[![Executable proof](https://github.com/brunnojob/csharp-offshore-calibration-regression/actions/workflows/proof.yml/badge.svg)](https://github.com/brunnojob/csharp-offshore-calibration-regression/actions/workflows/proof.yml)

![Recorded program execution](docs/proof/execution.svg)

[Verified run](https://github.com/brunnojob/csharp-offshore-calibration-regression/actions/runs/38018101561) · [Execution report](docs/proof/evidence.json)

Run `python .proof/record.py` after installing the prerequisites above. The scenarios execute repository code and verify exit codes and expected output. CI publishes `execution-proof` with the transcript, input fingerprints and source commit. The downloadable report identifies the exact tested version; the workflow badge tracks the latest run.

## Co-authorship

Contribution trailer:

```text
Co-authored-by: nyctophile <33561761+ineedfoundmyway@users.noreply.github.com>
```
