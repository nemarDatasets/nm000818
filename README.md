# Exploring the potential of fNIRS in capturing subjective cycling experiences

## Overview

This is a BIDS-NIRS 1.10.0 derivative release in SNIRF 1.1 format from Mendeley Data version 1. It contains 17 participants and 17 sessionless cycling recordings. Each recording has 54 channels sampled at 50 Hz; total duration is about 9.57 hours.

## Derivative processing & events

The source MNE-Python FIF files were converted to BIDS-NIRS/SNIRF. The released signal values were written unchanged. This is a derivative dataset because the signals are optical density (processed from measured light intensities), not raw measured intensities. The source FIF files label channels `hbo`/`hbr`; the release analysis treats `hbr` as 760 nm and `hbo` as 850 nm. In this copy, each root `*_channels.tsv` records 54 `NIRSCWOPTICALDENSITY` channels at nominal wavelengths 760 and 850 nm (units `n/a`), so the values are not molar hemoglobin concentrations.

All 17 participants have one `*_events.tsv` on disk. Event rows use `baseline starts` where present, `baseline ends/cycling starts`, and repeated `prompt` markers; durations are `n/a`. `sub-02` has no `baseline starts` row in its event file. The root `task-cycling_events.json` describes the event columns.

## Acquisition

According to the associated article, signals were recorded with an Artinis Brite MKII continuous-wave fNIRS system (760 and 850 nm, 50 Hz, 10 emitters and 8 detectors, 27 measurement channels) over the prefrontal cortex while participants cycled a pre-defined route. The 54 channels in this copy are those 27 source-detector pairs at two wavelengths.

## Source

- Dataset: Mendeley Data version 1, https://data.mendeley.com/datasets/sm52dzvj4n/1, DOI `10.17632/sm52dzvj4n.1`.
- Associated article (a separate publication, not the data source): "Exploring the potential of fNIRS in capturing subjective cycling experiences", PLOS One, https://doi.org/10.1371/journal.pone.0339027.

## Licence

The source dataset is released under `CC-BY-4.0`, and this copy keeps that licence. The root `LICENSE` file contains the licence text.

## Ethics

The associated article states: "The experimental setup and study were reviewed and approved by the Natural Sciences & Engineering Sciences (NES) Ethics Committee of the Faculty of Engineering Technology of the University of Twente (Request number: 230212)."

## Contents

The root contains BIDS-NIRS recordings under `sub-01/` through `sub-17/`, conversion and processing code under `code/`, and the `fnirs-montage` and `neuralreport` derivatives. The original source files (17 FIF recordings, 17 CSV files, 4 analysis notebooks, the participant workbook and a requirements file) are not included; they remain available from the Mendeley Data record. Re-running the conversion code requires downloading them first.
