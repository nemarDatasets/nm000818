# Review packet: mendeley_sm52dzvj4n

- cid: mendeley:sm52dzvj4n | family: other | census format: csv:34,fif:17,ipynb:4,xlsx:1,txt:1 | device: unknown | licence: CC-BY-4.0 | census hours unknown | census participants unknown
- BIDS tree: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/work/mendeley_sm52dzvj4n/bids
- converter snapshot: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/4eab3d511d/scripts/fnirs_bids (commit 4eab3d511d)
- dataset config: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/4eab3d511d/scripts/fnirs_bids/configs/mendeley_sm52dzvj4n.json

## Gate report
```json
{
 "id": "mendeley_sm52dzvj4n",
 "validator": {
  "rc": 0,
  "errors": 0,
  "warnings": 512,
  "codes": {
   "warning:SIDECAR_KEY_RECOMMENDED": 357,
   "warning:JSON_KEY_RECOMMENDED": 154,
   "warning:TOO_FEW_AUTHORS": 1
  },
  "schema": "1.2.7",
  "validator": null
 },
 "roundtrip": {
  "n": 17,
  "ok": 17,
  "data_exact": 17,
  "n_times_ok": 17,
  "time_equal": 17,
  "mne_ok": 17
 },
 "events": {
  "expected": 191,
  "tsv": 191,
  "src_stim_rows": 191,
  "duplicate_rows": 0,
  "placeholder_rows": 0,
  "from_source_events_tsv": 0,
  "onsets_beyond_recording": 0,
  "onset_unparsable": 0
 },
 "warnings": [],
 "privacy": {
  "n_files": 108,
  "findings": 0,
  "kinds": {},
  "tokens_checked": 0
 },
 "files": 108,
 "bytes": 761403617,
 "subjects": 17,
 "hours": 9.574,
 "verdict": "GATE_OK",
 "reasons": []
}
```
## Conversion report summary
- selected format table; formats seen {'duplicates_by_fingerprint': 0}; selected 17; ok 17; fail 0; subjects 17 (census measured unknown); hours 9.574; subject rules {'regex': 17}
- errors: 0
- first and last recordings (of 17):
  - {"bids": "sub-01/nirs/sub-01_task-cycling_nirs.snirf", "n_times_src": 96658, "n_times_out": 96658, "n_ch_src": 54, "data_exact": true, "time_equal": true, "events_src": 11, "events_tsv": 11, "events_from": "reader_stim", "fs": 50.0, "duration_s": 1933.16, "pos_dim": 3, "mne_ok": true, "notes": ["optode positions from the FIF channel locations (metres, coordinate frame 4 (FIFFV_COORD_HEAD))", "MNE-Python FIF raw read with mne.io.read_raw_fif; source/detector from the channel names; annotations -> events (onsets relative to the first sample)", "FIF channel labels re-typed as optical density (SNIRF dataType 99999, dataTypeLabel dOD), values unchanged: 'hbr' -> 760 nm, 'hbo' -> 850 nm (release notebook 2_waveform_analysis_pt_1.ipynb: cell 14 '# The raw data sometimes has mislabeled or inconsistent channel names from OxySoft. # Below, we map them to a consistent pattern (Sx_Dy wavelength).' w
  - {"bids": "sub-02/nirs/sub-02_task-cycling_nirs.snirf", "n_times_src": 97046, "n_times_out": 97046, "n_ch_src": 54, "data_exact": true, "time_equal": true, "events_src": 11, "events_tsv": 11, "events_from": "reader_stim", "fs": 50.0, "duration_s": 1940.92, "pos_dim": 3, "mne_ok": true, "notes": ["optode positions from the FIF channel locations (metres, coordinate frame 4 (FIFFV_COORD_HEAD))", "MNE-Python FIF raw read with mne.io.read_raw_fif; source/detector from the channel names; annotations -> events (onsets relative to the first sample)", "FIF channel labels re-typed as optical density (SNIRF dataType 99999, dataTypeLabel dOD), values unchanged: 'hbr' -> 760 nm, 'hbo' -> 850 nm (release notebook 2_waveform_analysis_pt_1.ipynb: cell 14 '# The raw data sometimes has mislabeled or inconsistent channel names from OxySoft. # Below, we map them to a consistent pattern (Sx_Dy wavelength).' w
  - {"bids": "sub-03/nirs/sub-03_task-cycling_nirs.snirf", "n_times_src": 94804, "n_times_out": 94804, "n_ch_src": 54, "data_exact": true, "time_equal": true, "events_src": 11, "events_tsv": 11, "events_from": "reader_stim", "fs": 50.0, "duration_s": 1896.08, "pos_dim": 3, "mne_ok": true, "notes": ["optode positions from the FIF channel locations (metres, coordinate frame 4 (FIFFV_COORD_HEAD))", "MNE-Python FIF raw read with mne.io.read_raw_fif; source/detector from the channel names; annotations -> events (onsets relative to the first sample)", "FIF channel labels re-typed as optical density (SNIRF dataType 99999, dataTypeLabel dOD), values unchanged: 'hbr' -> 760 nm, 'hbo' -> 850 nm (release notebook 2_waveform_analysis_pt_1.ipynb: cell 14 '# The raw data sometimes has mislabeled or inconsistent channel names from OxySoft. # Below, we map them to a consistent pattern (Sx_Dy wavelength).' w
  - {"bids": "sub-16/nirs/sub-16_task-cycling_nirs.snirf", "n_times_src": 115870, "n_times_out": 115870, "n_ch_src": 54, "data_exact": true, "time_equal": true, "events_src": 13, "events_tsv": 13, "events_from": "reader_stim", "fs": 50.0, "duration_s": 2317.4, "pos_dim": 3, "mne_ok": true, "notes": ["optode positions from the FIF channel locations (metres, coordinate frame 4 (FIFFV_COORD_HEAD))", "MNE-Python FIF raw read with mne.io.read_raw_fif; source/detector from the channel names; annotations -> events (onsets relative to the first sample)", "FIF channel labels re-typed as optical density (SNIRF dataType 99999, dataTypeLabel dOD), values unchanged: 'hbr' -> 760 nm, 'hbo' -> 850 nm (release notebook 2_waveform_analysis_pt_1.ipynb: cell 14 '# The raw data sometimes has mislabeled or inconsistent channel names from OxySoft. # Below, we map them to a consistent pattern (Sx_Dy wavelength).' 
  - {"bids": "sub-17/nirs/sub-17_task-cycling_nirs.snirf", "n_times_src": 144305, "n_times_out": 144305, "n_ch_src": 54, "data_exact": true, "time_equal": true, "events_src": 13, "events_tsv": 13, "events_from": "reader_stim", "fs": 50.0, "duration_s": 2886.1, "pos_dim": 3, "mne_ok": true, "notes": ["optode positions from the FIF channel locations (metres, coordinate frame 4 (FIFFV_COORD_HEAD))", "MNE-Python FIF raw read with mne.io.read_raw_fif; source/detector from the channel names; annotations -> events (onsets relative to the first sample)", "FIF channel labels re-typed as optical density (SNIRF dataType 99999, dataTypeLabel dOD), values unchanged: 'hbr' -> 760 nm, 'hbo' -> 850 nm (release notebook 2_waveform_analysis_pt_1.ipynb: cell 14 '# The raw data sometimes has mislabeled or inconsistent channel names from OxySoft. # Below, we map them to a consistent pattern (Sx_Dy wavelength).' 
- aggregates over recordings: {'data_exact': 17, 'time_equal': 17, 'mne_ok': 17, 'optodes_differ_from_first_run': 0, 'pos_dim_3': 17, 'events_from_reader_stim': 17}

## Tree (top level + first subject; tree total 108 files)
- .bidsignore
- .git
- .gitignore
- .nemar
- README
- code
- dataset_description.json
- participants.json
- participants.tsv
- sub-01
- sub-02
- sub-03
- sub-04
- sub-05
- sub-06
- sub-07
- sub-08
- sub-09
- sub-10
- sub-11
- sub-12
- sub-13
- sub-14
- sub-15
- sub-16

## dataset_description.json
```
{
  "Name": "Exploring the potential of fNIRS in capturing subjective cycling experiences",
  "BIDSVersion": "1.10.0",
  "DatasetType": "raw",
  "License": "CC-BY-4.0",
  "Authors": [
    "Chinpongsuwan, Siwakorn"
  ],
  "ReferencesAndLinks": [
    "https://doi.org/10.17632/sm52dzvj4n",
    "https://data.mendeley.com/datasets/sm52dzvj4n"
  ],
  "GeneratedBy": [
    {
      "Name": "fnirs_bids converter (ieeg-discovery-agent, scripts/fnirs_bids)",
      "Version": "4eab3d511d",
      "CodeURL": "https://github.com/bruAristimunha/ieeg-discovery-agent/tree/fnirs-bids/scripts/fnirs_bids",
      "Description": "Conversion of the public release to BIDS-NIRS for a private NEMAR copy"
    }
  ],
  "SourceDatasets": [
    {
      "DOI": "doi:10.17632/sm52dzvj4n",
      "URL": "https://data.mendeley.com/datasets/sm52dzvj4n"
    }
  ],
  "HowToAcknowledge": "Please cite the original data release (see SourceDatasets)."
}

```
## participants.tsv
```
participant_id
sub-01
sub-02
sub-03
sub-04
sub-05
sub-06
sub-07
sub-08
sub-09
sub-10
sub-11
sub-12
sub-13
sub-14
sub-15
sub-16
sub-17

```
## participants.json
```
{
  "participant_id": {
    "Description": "BIDS subject label (source code kept when it is a plain code; otherwise replaced by p### to avoid identifying names)"
  }
}

```
## README
```
# Exploring the potential of fNIRS in capturing subjective cycling experiences

Private NEMAR copy of a public fNIRS data release, converted to BIDS-NIRS (BIDS 1.10, SNIRF). It is not for publication by this deposit; please obtain and cite the original release.

## Original description (repository metadata, shortened)

Data and code for the paper Exploring the potential of fNIRS in capturing subjective cycling

## Source

- Repository: mendeley (mendeley:sm52dzvj4n)
- Dataset DOI: https://doi.org/10.17632/sm52dzvj4n
- URL: https://data.mendeley.com/datasets/sm52dzvj4n
- Creators (repository metadata): Chinpongsuwan, Siwakorn
- Publication year: 2025
- Licence stated by the source: CC-BY-4.0 (https://creativecommons.org/licenses/by/4.0/legalcode)

## Contents of this copy

- Recordings converted: 17 of 17 selected (table files in the release); subjects: 17; total duration: 9.574 h.
- fNIRS recording files found by the census, by format: {}. Only the MNE-Python FIF files were converted.
- Other files in the release, not converted (file type: count, from the census inventory): {'csv': 17, 'ipynb': 4, 'xlsx': 1}. They stay available from the source repository.
- P01-P17.csv are per-participant self-report rating rows (notebook 2: 'We have a CSV file with self-report data for each participant, e.g. valence ratings'); the four analysis notebooks and participants.xlsx are not converted.
- Tasks (BIDS task labels): cycling.
- BIDS channel types in the converted files (channel count over all runs): {'NIRSCWOPTICALDENSITY': 918}. channels.tsv units are n/a unless the SNIRF file states a dataUnit.

## Participants

- participants.tsv lists the 17 converted subjects. Only participant_id is given as a column; see the notes below for what the release states about the participants.
- The release file participants.xlsx (sheet 'Participants') lists Sex and Age for P01-P17; it is not carried into participants.tsv by this conversion (spreadsheet input not supported yet). Its acquisition date/time and device columns are deliberately not carried.

## Conversion

- MNE-Python FIF raw files were written to SNIRF 1.1. Optical-density columns became processed channels (SNIRF dataType 99999, dataTypeLabel dOD); values are unchanged. Source/detector indices are parsed from the FIF channel names ('S<s>_D<d> ...', 27 source-detector pairs); optode positions are the FIF channel locations; positions as stored in the source. Event codes from the marker (or Task) column became stim groups.
- MNE-Python FIF raw files P01-P17.fif built by the release notebook 1_convert_csv_to_mne_raw.ipynb ('convert CSV (from Brite) data into an MNE Raw object'): 54 channels named 'S<s>_D<d> hbo|hbr' (27 source-detector pairs), sfreq 50.0 Hz, annotations 'baseline starts', 'baseline ends/cycling starts', 'prompt'. The release analysis notebook 2_waveform_analysis_pt_1.ipynb treats these channels as optical density: cell 14 'The raw data sometimes has mislabeled or inconsistent channel names from OxySoft ... map them to a consistent pattern (Sx_Dy wavelength)' renames every 'hbr' to 760 and every 'hbo' to 850, cell 15 'Set all channel type to fnirs_od (optical density)', cell 17 'Workaround for setting wavelengths' (760/850), then beer_lambert_law with a per-participant DPF. This copy follows the release notebooks: the channels are written as optical density (SNIRF dataType 99999, dataTypeLabel dOD) at 760 nm (FIF label 'hbr') and 850 nm (FIF label 'hbo'), values unchanged; the BIDS channel names are 'S<s>_D<d> 760|850' as in the notebook.
- Subject labels: plain source codes are kept; other source codes (names, initials, dates in folder names) are replaced by p###. The source-file -> BIDS mapping is kept by the depositor and not included.
- No signal was filtered, resampled, cropped or rescaled. The conversion was checked by re-reading every output SNIRF and comparing samples, time vector and channel list with the source file (all equal), and by counting events independently in the source.
- 17 of 17 converted files open with mne.io.read_raw_snirf (MNE-Python).
- Original files are not included under sourcedata/ in this copy (they keep acquisition dates and source folder names that this copy removes); they remain available from the source repository.
- Notes from the readers: FIF channel labels re-typed as optical density (SNIRF dataType 99999, dataTypeLabel dOD), values unchanged: 'hbr' -> 760 nm, 'hbo' -> 850 nm (release notebook 2_waveform_analysis_pt_1.ipynb: cell 14 '# The raw data sometimes has mislabeled or inconsistent channel names from OxySoft. # Below, we map them to a consistent pattern (Sx_Dy wavelength).' with rename_channels_mapping {'S1_D1 hbr': 'S1_D1 760', 'S1_D1 hbo': 'S1_D1 850', ...} for all 27 pairs; cell 15 '# Set all channel type to fnirs_od (optical density)'; cell 17 '# Workaround for setting wavelengths' (loc[9] = 760 / 850 by name suffix); 3_waveform_analysis_pt_2.ipynb: '# 0-based are the 760 nm (HbR)', '# 1-based are the 850 nm (HbO)'); BIDS channel names carry the wavelength; MNE-Python FIF raw read with mne.io.read_raw_fif; source/detector from the channel names; annotations -> events (onsets relative to the first sample); optode positions from the FIF channel locations (metres, coordinate frame 4 (FIFFV_COORD_HEAD)).

## Optode positions

- Positions stored in the source files were kept as they are (dimensions seen: [3]). Coordinate frame: Optode positions as stored in the FIF channel locations, in metres, MNE head frame (FIFFV_COORD_HEAD). The release notebook 1_convert_csv_to_mne_raw.ipynb (cell 12) defines them in millimetres with coord_frame 'mni_tal'; MNE converted them to its head frame when the montage was set. Not transformed further.
- Census position class: (e) none.

## Events

- 191 events over all runs, one events.tsv per run with events; trial_type is the stimulus name in the source file.

## Known gaps

- no associated paper identified.
- channel kind: the FIF files label the channels hbo/hbr, but the release analysis notebook (2_waveform_analysis_pt_1.ipynb cells 14, 15, 17) treats them as optical density at 760 nm ('hbr' label) and 850 nm ('hbo' label) and applies Beer-Lambert with a per-participant DPF; the stored values (P01: 0.004 to 4.8, all positive) are not mol/L concentrations. This copy writes them as optical density at those wavelengths (values unchanged); the FIF labels are the depositor's.
- probe wavelengths are not in the FIF files; the release states 760 and 850 nm only in notebooks 2 and 3.
- the source Brite CSV exports are not in the release; the FIF files are the depositor's conversion (notebook 1 says 'CSV (from Brite)', notebook 2 says 'converted from OxySoft').
- event onsets were set by the depositor's notebook 1 (baseline starts 90 s before a 'brite_event' time, cycling starts at it, prompts every 180 s after it).
- no paper linked (census unlinked).


```
## sample sub-01/nirs/sub-01_task-cycling_nirs.json
```
{
  "TaskName": "cycling",
  "SamplingFrequency": 50.0,
  "NIRSChannelCount": 54,
  "NIRSSourceOptodeCount": 10,
  "NIRSDetectorOptodeCount": 8,
  "RecordingDuration": 1933.16,
  "RecordingType": "continuous"
}

```
## sample sub-01/nirs/sub-01_task-cycling_channels.tsv
```
name	type	source	detector	wavelength_nominal	units	status
S1_D1 760	NIRSCWOPTICALDENSITY	S1	D1	760.0	n/a	good
S1_D1 850	NIRSCWOPTICALDENSITY	S1	D1	850.0	n/a	good
S2_D1 760	NIRSCWOPTICALDENSITY	S2	D1	760.0	n/a	good
S2_D1 850	NIRSCWOPTICALDENSITY	S2	D1	850.0	n/a	good
S3_D1 760	NIRSCWOPTICALDENSITY	S3	D1	760.0	n/a	good
S3_D1 850	NIRSCWOPTICALDENSITY	S3	D1	850.0	n/a	good
S1_D2 760	NIRSCWOPTICALDENSITY	S1	D2	760.0	n/a	good
S1_D2 850	NIRSCWOPTICALDENSITY	S1	D2	850.0	n/a	good
S3_D2 760	NIRSCWOPTICALDENSITY	S3	D2	760.0	n/a	good
S3_D2 850	NIRSCWOPTICALDENSITY	S3	D2	850.0	n/a	good
S4_D2 760	NIRSCWOPTICALDENSITY	S4	D2	760.0	n/a	good
S4_D2 850	NIRSCWOPTICALDENSITY	S4	D2	850.0	n/a	good
S2_D3 760	NIRSCWOPTICALDENSITY	S2	D3	760.0	n/a	good
S2_D3 850	NIRSCWOPTICALDENSITY	S2	D3	850.0	n/a	good
S3_D3 760	NIRSCWOPTICALDENSITY	S3	D3	760.0	n/a	good
S3_D3 850	NIRSCWOPTICALDENSITY	S3	D3	850.0	n/a	good
S5_D3 760	NIRSCWOPTICALDENSITY	S5	D3	760.0	n/a	good
S5_D3 850	NIRSCWOPTICALDENSITY	S5	D3	850.0	n/a	good
S6_D3 760	NIRSCWOPTICALDENSITY	S6	D3	760.0	n/a	good
S6_D3 850	NIRSCWOPTICALDENSITY	S6	D3	850.0	n/a	good
S3_D4 760	NIRSCWOPTICALDENSITY	S3	D4	760.0	n/a	good
S3_D4 850	NIRSCWOPTICALDENSITY	S3	D4	850.0	n/a	good
S4_D4 760	NIRSCWOPTICALDENSITY	S4	D4	760.0	n/a	good
S4_D4 850	NIRSCWOPTICALDENSITY	S4	D4	850.0	n/a	good
S5_D4 760	NIRSCWOPTICALDENSITY	S5	D4	760.0	n/a	good
S5_D4 850	NIRSCWOPTICALDENSITY	S5	D4	850.0	n/a	good
S8_D4 760	NIRSCWOPTICALDENSITY	S8	D4	760.0	n/a	good
S8_D4 850	NIRSCWOPTICALDENSITY	S8	D4	8
```
## sample sub-01/nirs/sub-01_task-cycling_events.tsv
```
onset	duration	trial_type	value
13.54	n/a	baseline starts	1.0
103.540001	n/a	baseline ends/cycling starts	1.0
283.540009	n/a	prompt	1.0
463.540009	n/a	prompt	1.0
643.539978	n/a	prompt	1.0
823.539978	n/a	prompt	1.0
1003.539978	n/a	prompt	1.0
1183.540039	n/a	prompt	1.0
1363.540039	n/a	prompt	1.0
1543.540039	n/a	prompt	1.0
1723.540039	n/a	prompt	1.0

```
## sample sub-01/nirs/sub-01_optodes.tsv
```
name	type	x	y	z
S1	source	0.0376784	0.0842186	0.0490852
S2	source	0.0414508	0.0308661	0.0795715
S3	source	0.0213268	0.0452834	0.0869692
S4	source	0.00221695	0.0847119	0.0675043
S5	source	0.000963652	0.03711	0.0931438
S6	source	-0.0209417	-0.00108779	0.0906054
S7	source	0.0219175	-0.00267588	0.0903777
S8	source	-0.0179424	0.0488394	0.0867109
S9	source	-0.0343225	0.0860417	0.0492818
S10	source	-0.0373193	0.0302288	0.0819414
D1	detector	0.040675	0.0603724	0.0690337
D2	detector	0.02293	0.0697635	0.073974
D3	detector	0.0245143	0.0225105	0.0901501
D4	detector	6.43962e-06	0.0608611	0.0844453
D5	detector	0.00255231	0.0105605	0.0952039
D6	detector	-0.0217258	0.0730375	0.071789
D7	detector	-0.0198331	0.0254506	0.0913891
D8	detector	-0.0387974	0.0582954	0.0712731

```
## sample sub-01/nirs/sub-01_coordsystem.json
```
{
  "NIRSCoordinateSystem": "Other",
  "NIRSCoordinateUnits": "m",
  "NIRSCoordinateSystemDescription": "Optode positions as stored in the FIF channel locations, in metres, MNE head frame (FIFFV_COORD_HEAD). The release notebook 1_convert_csv_to_mne_raw.ipynb (cell 12) defines them in millimetres with coord_frame 'mni_tal'; MNE converted them to its head frame when the montage was set. Not transformed further."
}

```
