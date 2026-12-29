#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
npx --yes @marp-team/marp-cli slides.md --theme theme.css --pdf --allow-local-files -o PA1_Ganendra.pdf
