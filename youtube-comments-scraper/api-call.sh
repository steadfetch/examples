#!/usr/bin/env bash
set -euo pipefail
: "${APIFY_TOKEN:?export APIFY_TOKEN first}"

curl -s -X POST \
  "https://api.apify.com/v2/acts/steadfetch~youtube-comments-scraper/run-sync-get-dataset-items" \
  -H "Authorization: Bearer ${APIFY_TOKEN}" \
  -H 'Content-Type: application/json' \
  -d '{
    "startUrls": [
      {
        "url": "https://www.youtube.com/watch?v=kJQP7kiw5Fk"
      },
      {
        "url": "https://www.youtube.com/watch?v=9bZkp7q19f0"
      }
    ],
    "sortCommentsBy": "NEWEST_FIRST",
    "maxComments": 100
  }'
