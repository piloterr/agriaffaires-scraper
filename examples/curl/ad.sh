#!/usr/bin/env bash
# Agriaffaires Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/agriaffaires/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.agriaffaires.com/occasion/tracteur-agricole/47241155/new-holland-t7-245-autocommand.html
