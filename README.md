# Exploring the potential of fNIRS in capturing subjective cycling experiences

## Overview

This is a BIDS-NIRS 1.10.0 derivative release in SNIRF 1.1 format from Mendeley Data version 1. It contains 17 participants and 17 sessionless cycling recordings. The four original analysis notebooks and other upstream source files are not present on disk; `sourcedata/` is absent.

## Recording inventory

There are no session labels. Each subject has one recording.

| Subject | Recordings | Channels | Sampling rate (Hz) |
|---|---:|---:|---:|
| sub-01 | 1 | 54 | 50.0 |
| sub-02 | 1 | 54 | 50.0 |
| sub-03 | 1 | 54 | 50.0 |
| sub-04 | 1 | 54 | 50.0 |
| sub-05 | 1 | 54 | 50.0 |
| sub-06 | 1 | 54 | 50.0 |
| sub-07 | 1 | 54 | 50.0 |
| sub-08 | 1 | 54 | 50.0 |
| sub-09 | 1 | 54 | 50.0 |
| sub-10 | 1 | 54 | 50.0 |
| sub-11 | 1 | 54 | 50.0 |
| sub-12 | 1 | 54 | 50.0 |
| sub-13 | 1 | 54 | 50.0 |
| sub-14 | 1 | 54 | 50.0 |
| sub-15 | 1 | 54 | 50.0 |
| sub-16 | 1 | 54 | 50.0 |
| sub-17 | 1 | 54 | 50.0 |

Total duration is 34,468.00 seconds (9:34:28, approximately 9.5744 hours), summed from each recording's `RecordingDuration` in its `*_nirs.json`. The corresponding `*_channels.tsv` files each contain 54 data rows.

## Citation and source

The exact source dataset is Mendeley Data version 1: DOI `10.17632/sm52dzvj4n.1`, [Mendeley Data](https://data.mendeley.com/datasets/sm52dzvj4n/1). It is recorded in `dataset_description.json` under `SourceDatasets[0]` with DOI `10.17632/sm52dzvj4n.1` and Version `1`.

The associated article is a separate publication: [PLOS One DOI 10.1371/journal.pone.0339027](https://doi.org/10.1371/journal.pone.0339027). This release therefore does not treat the Mendeley Data record as the article; both citations are listed separately in `ReferencesAndLinks`. The article was verified as associated with the dataset.

## Licence and ethics

The dataset licence is `CC-BY-4.0`. The root `LICENSE` contains the official NEMAR CC-BY-4.0 text matching `dataset_description.json`.

The recorded ethics approval is from the Natural Sciences & Engineering Sciences (NES) Ethics Committee of the Faculty of Engineering Technology of the University of Twente (Request number: 230212).

## Directory layout

The following is the complete directory/file inventory on disk at curation time, excluding Git's internal `.git/` directory:

```text
    .bidsignore
    .gitattributes
    .github
    .github/workflows
    .github/workflows/bids-validation.yml
    .github/workflows/pr-merge.yml
    .github/workflows/version-check.yml
    .gitignore
    .nemar
    .nemar/metadata.json
    CHANGES
    LICENSE
    README.md
    code
    code/README
    code/conversion
    code/conversion/inputs
    code/conversion/inputs/census_measure.json
    code/conversion/inputs/census_row.json
    code/conversion/inputs/plan_row.json
    code/conversion/reproduce.py
    code/conversion/requirements.txt
    code/conversion/run.sh
    code/conversion/scripts
    code/conversion/scripts/fnirs_bids
    code/conversion/scripts/fnirs_bids/__init__.py
    code/conversion/scripts/fnirs_bids/bids_writer.py
    code/conversion/scripts/fnirs_bids/configs
    code/conversion/scripts/fnirs_bids/configs/mendeley_sm52dzvj4n.json
    code/conversion/scripts/fnirs_bids/convert.py
    code/conversion/scripts/fnirs_bids/dataset_text.py
    code/conversion/scripts/fnirs_bids/gate.py
    code/conversion/scripts/fnirs_bids/model.py
    code/conversion/scripts/fnirs_bids/packet.py
    code/conversion/scripts/fnirs_bids/privacy.py
    code/conversion/scripts/fnirs_bids/readers.py
    code/conversion/scripts/fnirs_bids/readers_epochs.py
    code/conversion/scripts/fnirs_bids/readers_extra.py
    code/conversion/scripts/fnirs_bids/readers_table.py
    code/conversion/scripts/fnirs_bids/readers_vendor.py
    code/conversion/scripts/fnirs_bids/snirf_io.py
    code/conversion/scripts/fnirs_bids/stage.py
    code/processing
    code/processing/README
    code/processing/config.py
    code/processing/fnirs_pipeline.py
    code/qc
    code/qc/README
    code/qc/channels.json
    code/qc/recordings.tsv
    code/qc/units.json
    code/summary.json
    dataset_description.json
    derivatives
    derivatives/fnirs-montage
    derivatives/fnirs-montage/README.md
    derivatives/fnirs-montage/dataset_description.json
    derivatives/fnirs-montage/montage_recordings.tsv
    derivatives/fnirs-montage/montages
    derivatives/fnirs-montage/montages.tsv
    derivatives/fnirs-montage/montages/channels.json
    derivatives/fnirs-montage/montages/mc7cb850fd1b4bc7c_channels.tsv
    derivatives/fnirs-montage/montages/mc7cb850fd1b4bc7c_optodes.tsv
    derivatives/fnirs-montage/sub-01
    derivatives/fnirs-montage/sub-01/nirs
    derivatives/fnirs-montage/sub-01/nirs/sub-01_space-fsaverage_coordsystem.json
    derivatives/fnirs-montage/sub-01/nirs/sub-01_space-fsaverage_optodes.tsv
    derivatives/fnirs-montage/sub-02
    derivatives/fnirs-montage/sub-02/nirs
    derivatives/fnirs-montage/sub-02/nirs/sub-02_space-fsaverage_coordsystem.json
    derivatives/fnirs-montage/sub-02/nirs/sub-02_space-fsaverage_optodes.tsv
    derivatives/fnirs-montage/sub-03
    derivatives/fnirs-montage/sub-03/nirs
    derivatives/fnirs-montage/sub-03/nirs/sub-03_space-fsaverage_coordsystem.json
    derivatives/fnirs-montage/sub-03/nirs/sub-03_space-fsaverage_optodes.tsv
    derivatives/fnirs-montage/sub-04
    derivatives/fnirs-montage/sub-04/nirs
    derivatives/fnirs-montage/sub-04/nirs/sub-04_space-fsaverage_coordsystem.json
    derivatives/fnirs-montage/sub-04/nirs/sub-04_space-fsaverage_optodes.tsv
    derivatives/fnirs-montage/sub-05
    derivatives/fnirs-montage/sub-05/nirs
    derivatives/fnirs-montage/sub-05/nirs/sub-05_space-fsaverage_coordsystem.json
    derivatives/fnirs-montage/sub-05/nirs/sub-05_space-fsaverage_optodes.tsv
    derivatives/fnirs-montage/sub-06
    derivatives/fnirs-montage/sub-06/nirs
    derivatives/fnirs-montage/sub-06/nirs/sub-06_space-fsaverage_coordsystem.json
    derivatives/fnirs-montage/sub-06/nirs/sub-06_space-fsaverage_optodes.tsv
    derivatives/fnirs-montage/sub-07
    derivatives/fnirs-montage/sub-07/nirs
    derivatives/fnirs-montage/sub-07/nirs/sub-07_space-fsaverage_coordsystem.json
    derivatives/fnirs-montage/sub-07/nirs/sub-07_space-fsaverage_optodes.tsv
    derivatives/fnirs-montage/sub-08
    derivatives/fnirs-montage/sub-08/nirs
    derivatives/fnirs-montage/sub-08/nirs/sub-08_space-fsaverage_coordsystem.json
    derivatives/fnirs-montage/sub-08/nirs/sub-08_space-fsaverage_optodes.tsv
    derivatives/fnirs-montage/sub-09
    derivatives/fnirs-montage/sub-09/nirs
    derivatives/fnirs-montage/sub-09/nirs/sub-09_space-fsaverage_coordsystem.json
    derivatives/fnirs-montage/sub-09/nirs/sub-09_space-fsaverage_optodes.tsv
    derivatives/fnirs-montage/sub-10
    derivatives/fnirs-montage/sub-10/nirs
    derivatives/fnirs-montage/sub-10/nirs/sub-10_space-fsaverage_coordsystem.json
    derivatives/fnirs-montage/sub-10/nirs/sub-10_space-fsaverage_optodes.tsv
    derivatives/fnirs-montage/sub-11
    derivatives/fnirs-montage/sub-11/nirs
    derivatives/fnirs-montage/sub-11/nirs/sub-11_space-fsaverage_coordsystem.json
    derivatives/fnirs-montage/sub-11/nirs/sub-11_space-fsaverage_optodes.tsv
    derivatives/fnirs-montage/sub-12
    derivatives/fnirs-montage/sub-12/nirs
    derivatives/fnirs-montage/sub-12/nirs/sub-12_space-fsaverage_coordsystem.json
    derivatives/fnirs-montage/sub-12/nirs/sub-12_space-fsaverage_optodes.tsv
    derivatives/fnirs-montage/sub-13
    derivatives/fnirs-montage/sub-13/nirs
    derivatives/fnirs-montage/sub-13/nirs/sub-13_space-fsaverage_coordsystem.json
    derivatives/fnirs-montage/sub-13/nirs/sub-13_space-fsaverage_optodes.tsv
    derivatives/fnirs-montage/sub-14
    derivatives/fnirs-montage/sub-14/nirs
    derivatives/fnirs-montage/sub-14/nirs/sub-14_space-fsaverage_coordsystem.json
    derivatives/fnirs-montage/sub-14/nirs/sub-14_space-fsaverage_optodes.tsv
    derivatives/fnirs-montage/sub-15
    derivatives/fnirs-montage/sub-15/nirs
    derivatives/fnirs-montage/sub-15/nirs/sub-15_space-fsaverage_coordsystem.json
    derivatives/fnirs-montage/sub-15/nirs/sub-15_space-fsaverage_optodes.tsv
    derivatives/fnirs-montage/sub-16
    derivatives/fnirs-montage/sub-16/nirs
    derivatives/fnirs-montage/sub-16/nirs/sub-16_space-fsaverage_coordsystem.json
    derivatives/fnirs-montage/sub-16/nirs/sub-16_space-fsaverage_optodes.tsv
    derivatives/fnirs-montage/sub-17
    derivatives/fnirs-montage/sub-17/nirs
    derivatives/fnirs-montage/sub-17/nirs/sub-17_space-fsaverage_coordsystem.json
    derivatives/fnirs-montage/sub-17/nirs/sub-17_space-fsaverage_optodes.tsv
    derivatives/neuralreport
    derivatives/neuralreport/README.md
    derivatives/neuralreport/dataset_description.json
    derivatives/neuralreport/report.html
    derivatives/neuralreport/summary.json
    participants.json
    participants.tsv
    sub-01
    sub-01/nirs
    sub-01/nirs/sub-01_coordsystem.json
    sub-01/nirs/sub-01_optodes.tsv
    sub-01/nirs/sub-01_task-cycling_channels.tsv
    sub-01/nirs/sub-01_task-cycling_events.tsv
    sub-01/nirs/sub-01_task-cycling_nirs.json
    sub-01/nirs/sub-01_task-cycling_nirs.snirf
    sub-02
    sub-02/nirs
    sub-02/nirs/sub-02_coordsystem.json
    sub-02/nirs/sub-02_optodes.tsv
    sub-02/nirs/sub-02_task-cycling_channels.tsv
    sub-02/nirs/sub-02_task-cycling_events.tsv
    sub-02/nirs/sub-02_task-cycling_nirs.json
    sub-02/nirs/sub-02_task-cycling_nirs.snirf
    sub-03
    sub-03/nirs
    sub-03/nirs/sub-03_coordsystem.json
    sub-03/nirs/sub-03_optodes.tsv
    sub-03/nirs/sub-03_task-cycling_channels.tsv
    sub-03/nirs/sub-03_task-cycling_events.tsv
    sub-03/nirs/sub-03_task-cycling_nirs.json
    sub-03/nirs/sub-03_task-cycling_nirs.snirf
    sub-04
    sub-04/nirs
    sub-04/nirs/sub-04_coordsystem.json
    sub-04/nirs/sub-04_optodes.tsv
    sub-04/nirs/sub-04_task-cycling_channels.tsv
    sub-04/nirs/sub-04_task-cycling_events.tsv
    sub-04/nirs/sub-04_task-cycling_nirs.json
    sub-04/nirs/sub-04_task-cycling_nirs.snirf
    sub-05
    sub-05/nirs
    sub-05/nirs/sub-05_coordsystem.json
    sub-05/nirs/sub-05_optodes.tsv
    sub-05/nirs/sub-05_task-cycling_channels.tsv
    sub-05/nirs/sub-05_task-cycling_events.tsv
    sub-05/nirs/sub-05_task-cycling_nirs.json
    sub-05/nirs/sub-05_task-cycling_nirs.snirf
    sub-06
    sub-06/nirs
    sub-06/nirs/sub-06_coordsystem.json
    sub-06/nirs/sub-06_optodes.tsv
    sub-06/nirs/sub-06_task-cycling_channels.tsv
    sub-06/nirs/sub-06_task-cycling_events.tsv
    sub-06/nirs/sub-06_task-cycling_nirs.json
    sub-06/nirs/sub-06_task-cycling_nirs.snirf
    sub-07
    sub-07/nirs
    sub-07/nirs/sub-07_coordsystem.json
    sub-07/nirs/sub-07_optodes.tsv
    sub-07/nirs/sub-07_task-cycling_channels.tsv
    sub-07/nirs/sub-07_task-cycling_events.tsv
    sub-07/nirs/sub-07_task-cycling_nirs.json
    sub-07/nirs/sub-07_task-cycling_nirs.snirf
    sub-08
    sub-08/nirs
    sub-08/nirs/sub-08_coordsystem.json
    sub-08/nirs/sub-08_optodes.tsv
    sub-08/nirs/sub-08_task-cycling_channels.tsv
    sub-08/nirs/sub-08_task-cycling_events.tsv
    sub-08/nirs/sub-08_task-cycling_nirs.json
    sub-08/nirs/sub-08_task-cycling_nirs.snirf
    sub-09
    sub-09/nirs
    sub-09/nirs/sub-09_coordsystem.json
    sub-09/nirs/sub-09_optodes.tsv
    sub-09/nirs/sub-09_task-cycling_channels.tsv
    sub-09/nirs/sub-09_task-cycling_events.tsv
    sub-09/nirs/sub-09_task-cycling_nirs.json
    sub-09/nirs/sub-09_task-cycling_nirs.snirf
    sub-10
    sub-10/nirs
    sub-10/nirs/sub-10_coordsystem.json
    sub-10/nirs/sub-10_optodes.tsv
    sub-10/nirs/sub-10_task-cycling_channels.tsv
    sub-10/nirs/sub-10_task-cycling_events.tsv
    sub-10/nirs/sub-10_task-cycling_nirs.json
    sub-10/nirs/sub-10_task-cycling_nirs.snirf
    sub-11
    sub-11/nirs
    sub-11/nirs/sub-11_coordsystem.json
    sub-11/nirs/sub-11_optodes.tsv
    sub-11/nirs/sub-11_task-cycling_channels.tsv
    sub-11/nirs/sub-11_task-cycling_events.tsv
    sub-11/nirs/sub-11_task-cycling_nirs.json
    sub-11/nirs/sub-11_task-cycling_nirs.snirf
    sub-12
    sub-12/nirs
    sub-12/nirs/sub-12_coordsystem.json
    sub-12/nirs/sub-12_optodes.tsv
    sub-12/nirs/sub-12_task-cycling_channels.tsv
    sub-12/nirs/sub-12_task-cycling_events.tsv
    sub-12/nirs/sub-12_task-cycling_nirs.json
    sub-12/nirs/sub-12_task-cycling_nirs.snirf
    sub-13
    sub-13/nirs
    sub-13/nirs/sub-13_coordsystem.json
    sub-13/nirs/sub-13_optodes.tsv
    sub-13/nirs/sub-13_task-cycling_channels.tsv
    sub-13/nirs/sub-13_task-cycling_events.tsv
    sub-13/nirs/sub-13_task-cycling_nirs.json
    sub-13/nirs/sub-13_task-cycling_nirs.snirf
    sub-14
    sub-14/nirs
    sub-14/nirs/sub-14_coordsystem.json
    sub-14/nirs/sub-14_optodes.tsv
    sub-14/nirs/sub-14_task-cycling_channels.tsv
    sub-14/nirs/sub-14_task-cycling_events.tsv
    sub-14/nirs/sub-14_task-cycling_nirs.json
    sub-14/nirs/sub-14_task-cycling_nirs.snirf
    sub-15
    sub-15/nirs
    sub-15/nirs/sub-15_coordsystem.json
    sub-15/nirs/sub-15_optodes.tsv
    sub-15/nirs/sub-15_task-cycling_channels.tsv
    sub-15/nirs/sub-15_task-cycling_events.tsv
    sub-15/nirs/sub-15_task-cycling_nirs.json
    sub-15/nirs/sub-15_task-cycling_nirs.snirf
    sub-16
    sub-16/nirs
    sub-16/nirs/sub-16_coordsystem.json
    sub-16/nirs/sub-16_optodes.tsv
    sub-16/nirs/sub-16_task-cycling_channels.tsv
    sub-16/nirs/sub-16_task-cycling_events.tsv
    sub-16/nirs/sub-16_task-cycling_nirs.json
    sub-16/nirs/sub-16_task-cycling_nirs.snirf
    sub-17
    sub-17/nirs
    sub-17/nirs/sub-17_coordsystem.json
    sub-17/nirs/sub-17_optodes.tsv
    sub-17/nirs/sub-17_task-cycling_channels.tsv
    sub-17/nirs/sub-17_task-cycling_events.tsv
    sub-17/nirs/sub-17_task-cycling_nirs.json
    sub-17/nirs/sub-17_task-cycling_nirs.snirf
    task-cycling_events.json
```

