#!/usr/bin/env bash
set -euo pipefail
: "${APIFY_TOKEN:?export APIFY_TOKEN first}"

curl -s -X POST \
  "https://api.apify.com/v2/acts/steadfetch~google-autocomplete-scraper/run-sync-get-dataset-items" \
  -H "Authorization: Bearer ${APIFY_TOKEN}" \
  -H 'Content-Type: application/json' \
  -d '{
    "keywords": [
      "solar panels"
    ],
    "language": "en",
    "country": "us",
    "expansionPatterns": [
      "questionPrefixes"
    ],
    "maxDepth": 1,
    "maxQueries": 50
  }'
