#!/usr/bin/env bash
# Build mnemosyne.plugin, the package to upload to the Claude app.
set -euo pipefail

cd "$(dirname "$0")"
rm -f mnemosyne.plugin
python3 -m zipfile -c mnemosyne.plugin .claude-plugin skills
echo "Built mnemosyne.plugin"
