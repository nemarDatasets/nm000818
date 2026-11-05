VERIFY: RESOLVED
P0-1 RESOLVED The channels are now optical density at 760/850 nm, as the release notebooks state. Quotes, re-read from the source /voyager/ceph/groups/sdp190/bpinto/fnirs500-20261103/data/mendeley/sm52dzvj4n/2_waveform_analysis_pt_1.ipynb:
  cell 14: "# The raw data sometimes has mislabeled or inconsistent channel names from OxySoft. # Below, we map them to a consistent pattern (Sx_Dy wavelength)." followed by rename_channels_mapping = {'S1_D1 hbr': 'S1_D1 760', 'S1_D1 hbo': 'S1_D1 850', ...}. I parsed all 54 entries: each keeps its own S-D pair, and the only mappings are hbr->760 and hbo->850.
  cell 15: "# Set all channel type to fnirs_od (optical density)".
  cell 17: "# Workaround for setting wavelengths": loc[9] = 760 for names ending '760' and 850 for names ending '850'.
  3_waveform_analysis_pt_2.ipynb uses the same mapping and comments "# 0-based are the 760 nm (HbR)" / "# 1-based are the 850 nm (HbO)".
  The config (configs/mendeley_sm52dzvj4n.json at 4eab3d511d) sets fif_kind_map hbr {dOD, 760} and hbo {dOD, 850}.
  Tree checks:
  - SNIRF for sub-01, sub-09 and sub-17: probe/wavelengths [760, 850]; 54 measurementLists, all dataType 99999, dataTypeLabel dOD, no dataUnit.
  - Mapping: each SNIRF column (source, detector, wavelengthIndex) matched against the FIF channel 'S<s>_D<d> hbr' for 760 and 'hbo' for 850. P01: 54/54 exact array_equal. P09 and P17 show the same pairing.
  - channels.tsv over all 17 runs: 459 NIRSCWOPTICALDENSITY at 760.0 and 459 at 850.0, units n/a. No NIRSCWHBO/HBR or M remains.
  - mne.io.read_raw_snirf: fnirs_od, loc[9] {760, 850}, 50 Hz.
  - loadcheck/mendeley_sm52dzvj4n.json (11:15:53Z, after the re-gate): LOAD_OK, 17/17, n_bad 0, fnirs_od 918, wavelengths [760, 850], 191 annotations.
  - README line 54 keeps the source hbo/hbr labels and the reason for re-typing.
P1-2 RESOLVED The false known gap "probe wavelengths not stated ... in the release" is gone. README line 55 now reads "probe wavelengths are not in the FIF files; the release states 760 and 850 nm only in notebooks 2 and 3", and line 40 quotes cells 14/15/17.
P1-3 RESOLVED (interim fix, as the review allowed) The README no longer says "No per-subject demographic table was found" (0 hits). README line 30 / participants_note says participants.xlsx lists Sex and Age and that they are not carried, and that the date/time and device columns are deliberately left out. participants.tsv has participant_id only (17 rows). Not done yet: the actual xlsx import (NEEDS_CODE #2: convert.py participants_csv .xlsx branch with allow-list {Sex: sex, Age: age}, never Date/Time/serial).
Gate: STATE 2026-11-05T11:14:08Z gated_ok, GATE_OK, snapshot 4eab3d511d. P2 items checked in passing: README line 22 inventory no longer lists 'fif'; line 21 says "Only the MNE-Python FIF files were converted"; the coordinate description gives the MNE head frame.
