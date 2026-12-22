#!/usr/bin/env bash
set -euo pipefail
: "${APIFY_TOKEN:?export APIFY_TOKEN first}"

curl -s -X POST \
  "https://api.apify.com/v2/acts/steadfetch~career-site-jobs-scraper/run-sync-get-dataset-items" \
  -H "Authorization: Bearer ${APIFY_TOKEN}" \
  -H 'Content-Type: application/json' \
  -d '{
    "careerSites": [
      "https://boards.greenhouse.io/stripe",
      "https://boards.greenhouse.io/anthropic"
    ],
    "locations": [
      "London"
    ],
    "maxItems": 50,
    "maxItemsPerSite": 25,
    "includeDescription": false
  }'
