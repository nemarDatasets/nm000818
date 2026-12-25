#!/usr/bin/env bash
# Re-run the BIDS conversion of mendeley_sm52dzvj4n from sourcedata/mendeley_sm52dzvj4n/ (converter commit ca02b73ce3).
# usage: bash code/conversion/run.sh <deposit root (this dataset)> <new output dir> [work dir]
# The source files are not part of this dataset: download them from https://data.mendeley.com/datasets/sm52dzvj4n/1
# into sourcedata/mendeley_sm52dzvj4n/ first.
# Needs python 3.12 with code/conversion/requirements.txt. The converter reads the census record of the release
# (code/conversion/inputs/); reproduce.py points it at sourcedata/mendeley_sm52dzvj4n/ instead of the campaign path
# (<workspace>). Archives are staged (extracted) into the work dir. Output is a new BIDS tree; compare with this one.
set -euo pipefail
ROOT=$(cd "$1" && pwd); OUT=$2; WORK=${3:-$(mktemp -d)}
HERE=$ROOT/code/conversion
cd "$HERE/scripts"
python "$HERE/reproduce.py" --id mendeley_sm52dzvj4n --source "$ROOT/sourcedata/mendeley_sm52dzvj4n" --inputs "$HERE/inputs" \
  --out "$OUT" --work "$WORK" --config "fnirs_bids/configs/mendeley_sm52dzvj4n.json" --commit ca02b73ce3
