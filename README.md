# Exploring the potential of fNIRS in capturing subjective cycling experiences

## Overview

This is a BIDS-NIRS 1.10.0 derivative release in SNIRF 1.1 format from Mendeley Data version 1. It contains 17 participants and 17 sessionless cycling recordings. Each recording has 54 channels sampled at 50 Hz; total duration is about 9.57 hours.

## Derivative processing & events

The source MNE-Python FIF files were converted to BIDS-NIRS/SNIRF. The released signal values were written unchanged. This is a derivative dataset because the signals are optical density (processed from measured light intensities), not raw measured intensities. The source FIF files label channels `hbo`/`hbr`; the release analysis treats `hbr` as 760 nm and `hbo` as 850 nm. In this copy, each root `*_channels.tsv` records 54 `NIRSCWOPTICALDENSITY` channels at nominal wavelengths 760 and 850 nm (units `n/a`), so the values are not molar hemoglobin concentrations.

All 17 participants have one `*_events.tsv` on disk. Event rows use `baseline starts` where present, `baseline ends/cycling starts`, and repeated `prompt` markers; durations are `n/a`. `sub-02` has no `baseline starts` row in its event file. The root `task-cycling_events.json` describes the event columns.

## Citation and source

The exact source is Mendeley Data version 1: DOI `10.17632/sm52dzvj4n.1`, [Mendeley Data](https://data.mendeley.com/datasets/sm52dzvj4n/1). The associated article is [PLOS One DOI 10.1371/journal.pone.0339027](https://doi.org/10.1371/journal.pone.0339027). Both are listed separately in `dataset_description.json`.

## Licence and ethics

The dataset licence is `CC-BY-4.0`; the root `LICENSE` contains the official NEMAR licence text. Ethics approval was granted by the Natural Sciences & Engineering Sciences (NES) Ethics Committee of the Faculty of Engineering Technology of the University of Twente (Request number: 230212).

## Contents

The root contains BIDS-NIRS recordings under `sub-01/` through `sub-17/`, conversion and processing code under `code/`, and the `fnirs-montage` and `neuralreport` derivatives. The original source FIF files and upstream analysis notebooks are not included.
