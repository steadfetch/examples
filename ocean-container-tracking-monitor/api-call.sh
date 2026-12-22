#!/usr/bin/env bash
set -euo pipefail
: "${APIFY_TOKEN:?export APIFY_TOKEN first}"

curl -s -X POST \
  "https://api.apify.com/v2/acts/steadfetch~ocean-container-tracking-monitor/run-sync-get-dataset-items" \
  -H "Authorization: Bearer ${APIFY_TOKEN}" \
  -H 'Content-Type: application/json' \
  -d '{
    "refs": [
      "DRYU9684015",
      "6468636830"
    ],
    "carrier": "auto"
  }'
