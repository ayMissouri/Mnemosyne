#!/usr/bin/env bash
# Build mnemosyne.skill, the package to upload to the Claude app.
set -euo pipefail

cd "$(dirname "$0")"
rm -f mnemosyne.skill
python3 -m zipfile -c mnemosyne.skill mnemosyne/
echo "Built mnemosyne.skill"
