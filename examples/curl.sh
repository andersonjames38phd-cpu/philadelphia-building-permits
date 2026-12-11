#!/usr/bin/env bash
# Philadelphia Building Permits - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~philadelphia-building-permits"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. Permits issued in the latest 30 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "issuedWithinDays": 30,
    "maxResults": 1000
  }'

# 2. Commercial permits with a contractor this week (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "issuedWithinDays": 7,
    "propertyType": "commercial",
    "onlyWithContractor": true,
    "maxResults": 500
  }'

# 3. New construction permits in the last 60 days (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "issuedWithinDays": 60,
    "workTypes": [
      "new construction"
    ],
    "maxResults": 200
  }'
