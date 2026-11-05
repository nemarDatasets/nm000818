VERDICT: FIX

# QA review: mendeley_sm52dzvj4n (lane 9, MNE load-check follow-up)

Reviewer: code-review-expert lane 9, 2026-11-05. Tree: R6/work/mendeley_sm52dzvj4n/bids (gate 08:19Z), snapshot fc98802212,
config scripts/fnirs_bids/configs/mendeley_sm52dzvj4n.json (reader `mne_fif`, readers_extra.py:209-256). Source:
/voyager/ceph/groups/sdp190/bpinto/fnirs500-20261103/data/mendeley/sm52dzvj4n (17 P<nn>.fif, 17 P<nn>.csv, 4 notebooks, participants.xlsx).

## Summary
The 17 FIF files were copied sample-exactly (54 ch, 50 Hz, 191 annotation events). The data are probably labelled with the wrong type,
though: the FIF channel names say `hbo/hbr`, but the release's own analysis notebook renames them to 760/850 nm, re-types them as optical
density and runs Beer-Lambert on them. The values (0.004-4.8, all positive) cannot be mol/L. So the wavelengths ARE stated in the release,
which makes the MNE load failure a converter/config gap (case a), not a release gap. The README also says no demographic table exists, but
participants.xlsx has sex and age.

## Load-check reason (R6/loadcheck/mendeley_sm52dzvj4n.json: 17/17 "The data contains 0 wavelengths")
- Cause: SNIRF `probe/wavelengths = []`; all channels dataType 99999 HbO/HbR, unit M (read_mne_fif maps 'hbo'/'hbr' to PROCESSED,
  readers_extra.py:227-229). FIF `loc[9]` is NaN for all 54 channels, so the FIF itself carries no wavelength.
- Classification: (a). The wavelengths and the channel kind are stated in the release, in notebook 2_waveform_analysis_pt_1.ipynb:
  - cell 14: "# The raw data sometimes has mislabeled or inconsistent channel names from OxySoft. # Below, we map them to a consistent
    pattern (Sx_Dy wavelength)." followed by `rename_channels_mapping = {'S1_D1 hbr': 'S1_D1 760', 'S1_D1 hbo': 'S1_D1 850', ...}` for
    all 27 pairs (every `hbr` -> 760, every `hbo` -> 850);
  - cell 15: "# Set all channel type to fnirs_od (optical density)" with `ch_types = ['fnirs_od', ...]` (54x);
  - cell 17: "# Workaround for setting wavelengths": loc[9] = 760 / 850 by name suffix;
  - then `raw_haemo = mne.preprocessing.nirs.beer_lambert_law(raw, ppf=DPF[participant_id]/50)` with a per-participant `DPF = {...}` dict.
  - 3_waveform_analysis_pt_2.ipynb repeats it: "# 0-based are the 760 nm (HbR)", "# 1-based are the 850 nm (HbO)".
  The config known_gap "probe wavelengths not stated in the FIF files or the release" is therefore wrong (it is true only for the FIF files).

## Findings

P0-1 Wrong data type/unit for all 918 channels (17 runs x 54). The tree writes HbO/HbR in mol/L (channels.tsv `NIRSCWHBO/NIRSCWHBR`, units `M`;
  README "hbo/hbr values in mol/L as stored by MNE"). The release analysis treats the same channels as optical density at 760 nm
  ('hbr' label) and 850 nm ('hbo' label) (quotes above). The values agree with that reading and not with Hb: P01.fif min 0.0038, max 4.82,
  median |x| 2.87, per-channel std ~0.5-1.1, all positive. Hb concentration changes in mol/L are on the order of 1e-6.
  Validator, round trip and privacy gates cannot see this: they compare the output with the same reader's interpretation.
  Fix (NEEDS_CODE #1): let `mne_fif` take a per-dataset kind map and write these channels as SNIRF processed `dOD` (dataType 99999,
  dataTypeLabel "dOD", wavelengthIndex 1/2, probe/wavelengths [760, 850]; BIDS type NIRSCWOPTICALDENSITY, units n/a or "unitless"). MNE then reads
  them as fnirs_od (`_snirf.py:474-477`), which also clears the load check. Keep the source labels in channels.tsv `description` or the README,
  and quote notebook 2 cells 14/15/17 in the README. If Bruno does not want to override the depositor's FIF labels, the minimum fix is to drop
  the claim "hbo/hbr values in mol/L" and state the contradiction in Known gaps (config text, PROPOSED_CONFIG does this either way).

P1-2 The known gap "probe wavelengths not stated ... in the release" is false (see the load-check section). Fixed together with P0-1. Until then, the
  PROPOSED_CONFIG known_gaps text below gives the correct statement.

P1-3 The README says "No per-subject demographic table was found in the release, so only participant_id is given" (dataset_text.py:399).
  That is false: participants.xlsx (sheet "Participants") has columns ID, Sex, Age for P01-P17 (sex values f/m, ages 19-35), plus other
  columns. `participants_csv` reads only text CSV/TSV (convert.py:1237-1260), so the xlsx cannot be used now.
  Fix: NEEDS_CODE #2 (xlsx support in participants_csv). Until then, use `participants_note` (PROPOSED_CONFIG) to say the table exists and is not carried.
  PRIVACY: the same sheet also holds per-participant acquisition Date and Time, a device serial column, and hair colour / cap size /
  route columns. Carry only ID -> participant_id, Sex -> sex, Age -> age. Never carry Date/Time. (No values copied here.)

P2-4 The known gap "Hb conversion settings such as DPF not stated" is false. Notebook 2 defines a per-participant `DPF = {...}` dict
  ("# Mapping of participants to differential pathlength factors (DPF)") and calls `beer_lambert_law(raw, ppf=DPF[participant_id]/50)`.
  It also shows that the FIF data are pre-Beer-Lambert. Fix: config text (PROPOSED_CONFIG).

P2-5 The README contradicts itself on coordinates and gets the frame wrong. "Conversion" says "channel positions in MNI (coord_frame 'mni_tal')".
  "Optode positions" and coordsystem.json say "The coordinate frame is not stated in the files ... Other". In fact, notebook 1 cell 12 defines
  optode positions in mm with `coord_frame = 'mni_tal'` (e.g. S1 at 36.67, 73.91, 5.64 mm). The FIF stores them after MNE's transform in
  FIFFV_COORD_HEAD (dig LPA/Nasion in head frame), and the SNIRF holds these head-frame metres (S1 0.0377, 0.0842, 0.0491). NIRSCoordinateSystem
  "Other" is acceptable, but the description must say what the frame is. Fix: `coord_description` (PROPOSED_CONFIG). Optional NEEDS_CODE #3:
  write the release's stated MNI positions (notebook 1 cell 12) instead, with NIRSCoordinateSystem MNI / units mm.

P2-6 README boilerplate is wrong for this reader. "Other files in the release, not converted ...: {'fif': 17, ...}" (the 17 FIF ARE the converted
  files); "Only the table files were converted"; "The tables carry no probe pair list, so source/detector indices are the channel
  numbers of the export (S<k>_D<k>), not optode identities" (false: the FIF names are S-D pairs with positions). Fix: `layout_note` in the config
  (dataset_text.py:462); NEEDS_CODE #4 for the inventory line.

P3-7 The release contradicts itself on the export software: notebook 1 cell 0 "convert CSV (from Brite) data", notebook 2 cell 4 "previously exported
  and converted from OxySoft". The README should quote both. The device is named only as "Brite" in the release; add no manufacturer value
  beyond what is quoted.

P3-8 P<nn>.csv (17) are per-participant self-report rows (notebook 2: "We have a CSV file with self-report data for each participant, e.g.
  valence ratings"; 35-47 bytes, rows of small integers). The README lists them only as generic 'csv': 17. Name them in not_converted_note.

## Checks performed
- h5py on sub-01 SNIRF: wavelengths []; ml1 dataType 99999, label HbR, unit M; time 96658 samples, 1/dt = 50.0 (sidecar 50.0 OK); stim groups
  'baseline ends/cycling starts' (1), 'baseline starts' (1), 'prompt' (9) = 11 = events.tsv rows; MeasurementDate unknown; SubjectID 01.
- mne.io.read_raw_fif P01.fif: meas_date None, subject_info his_id only (not carried), loc[9] NaN, coord_frame HEAD, 25 dig points,
  annotations orig_time None and first_samp 0, so onsets are unchanged (13.54 = brite_event-90 per notebook 1 cell 10). Value range as in P0-1.
- Notebooks parsed as JSON (source and text outputs; base64 images skipped): cells quoted above.
- participants.xlsx header and value types only (IDs P01-P17, then empty rows); no identifying values copied.
- Gates: validator 0 errors, round trip 17/17 exact, events 191 = 191, privacy 0. Valid for samples and time; blind to P0-1.
- Subject grouping: P01-P17 -> sub-01..17, 17 FIF, 17 xlsx IDs; plausible.

## Not covered
- Did not open SNIRF files other than sub-01 (gate covers them). Did not check the 2nd/3rd notebooks' DPF values or analysis beyond the quoted cells.
  No paper search (census: unlinked).

## PROPOSED_CONFIG
Text and metadata fixes only. P0-1 needs NEEDS_CODE #1 (proposed key `fif_kind_map`, not in the config yet).
```json
{
 "reader": "mne_fif",
 "include_regex": "^P\\d{2}\\.fif$",
 "extra_files": ["P01.fif", "P02.fif", "P03.fif", "P04.fif", "P05.fif", "P06.fif", "P07.fif", "P08.fif", "P09.fif",
                 "P10.fif", "P11.fif", "P12.fif", "P13.fif", "P14.fif", "P15.fif", "P16.fif", "P17.fif"],
 "subject_regex": "^P(\\d{2})\\.fif$",
 "task": "cycling",
 "table_note": "MNE-Python FIF raw files P01-P17.fif built by the release notebook 1_convert_csv_to_mne_raw.ipynb ('convert CSV (from Brite) data into an MNE Raw object'): 54 channels named 'S<s>_D<d> hbo|hbr' (27 source-detector pairs), sfreq 50.0 Hz, annotations 'baseline starts', 'baseline ends/cycling starts', 'prompt'. The release analysis notebook 2_waveform_analysis_pt_1.ipynb treats these channels as optical density: cell 14 'The raw data sometimes has mislabeled or inconsistent channel names from OxySoft ... map them to a consistent pattern (Sx_Dy wavelength)' renames every 'hbr' to 760 and every 'hbo' to 850, cell 15 'Set all channel type to fnirs_od (optical density)', cell 17 'Workaround for setting wavelengths' (760/850), then beer_lambert_law with a per-participant DPF.",
 "layout_note": "Source/detector indices are parsed from the FIF channel names ('S<s>_D<d> ...', 27 source-detector pairs); optode positions are the FIF channel locations",
 "coord_description": "Optode positions as stored in the FIF channel locations, in metres, MNE head frame (FIFFV_COORD_HEAD). The release notebook 1_convert_csv_to_mne_raw.ipynb (cell 12) defines them in millimetres with coord_frame 'mni_tal'; MNE converted them to its head frame when the montage was set. Not transformed further.",
 "participants_note": [
  "The release file participants.xlsx (sheet 'Participants') lists Sex and Age for P01-P17; it is not carried into participants.tsv by this conversion (spreadsheet input not supported yet). Its acquisition date/time and device columns are deliberately not carried."
 ],
 "not_converted_note": "P01-P17.csv are per-participant self-report rating rows (notebook 2: 'We have a CSV file with self-report data for each participant, e.g. valence ratings'); the four analysis notebooks and participants.xlsx are not converted.",
 "known_gaps": [
  "channel kind: the FIF files label the channels hbo/hbr, but the release analysis notebook (2_waveform_analysis_pt_1.ipynb cells 14, 15, 17) treats them as optical density at 760 nm ('hbr' label) and 850 nm ('hbo' label) and applies Beer-Lambert with a per-participant DPF; the stored values (P01: 0.004 to 4.8, all positive) are not mol/L concentrations",
  "probe wavelengths are not in the FIF files; the release states 760 and 850 nm only in notebooks 2 and 3",
  "the source Brite CSV exports are not in the release; the FIF files are the depositor's conversion (notebook 1 says 'CSV (from Brite)', notebook 2 says 'converted from OxySoft')",
  "event onsets were set by the depositor's notebook 1 (baseline starts 90 s before a 'brite_event' time, cycling starts at it, prompts every 180 s after it)",
  "no paper linked (census unlinked)"
 ]
}
```

## NEEDS_CODE
1. readers_extra.py:209 `read_mne_fif(path)` -> `read_mne_fif(path, kind_map=cfg.get('fif_kind_map'))`, with convert.py:1008-1009 passing it on.
   For this dataset: `"fif_kind_map": {"hbr": {"kind": "dOD", "wavelength": 760}, "hbo": {"kind": "dOD", "wavelength": 850}, "evidence":
   "2_waveform_analysis_pt_1.ipynb cells 14/15/17"}`. Write SNIRF 99999/'dOD' with wavelengthIndex and probe/wavelengths [760, 850]; BIDS
   NIRSCWOPTICALDENSITY with wavelength_nominal 760/850; no 'M' unit; keep the original FIF channel names in channels.tsv or the README. Re-run the gate and the MNE load check.
2. convert.py:1237-1260 `participants_csv`: accept .xlsx (openpyxl, a named sheet, stop at the first empty ID row), with an explicit column
   allow-list (here {"Sex": "sex", "Age": "age"}, id_col "ID", id_regex "^P(\\d{2})$"). Never import date/time columns.
3. (optional) a config option to write release-stated MNI optode positions (notebook 1 cell 12, mm) with NIRSCoordinateSystem "MNI" instead of the MNE head frame.
4. dataset_text.py:359: exclude the converted files (17 FIF) from the "not converted" census inventory, and replace "Only the table files were converted" with the reader name.
