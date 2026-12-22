#!/usr/bin/env bash
set -euo pipefail
: "${APIFY_TOKEN:?export APIFY_TOKEN first}"

curl -s -X POST \
  "https://api.apify.com/v2/acts/steadfetch~google-hotels-scraper/run-sync-get-dataset-items" \
  -H "Authorization: Bearer ${APIFY_TOKEN}" \
  -H 'Content-Type: application/json' \
  -d '{
    "city": "Barcelona",
    "maxResults": 40,
    "currency": "EUR",
    "language": "en",
    "country": "es"
  }'
