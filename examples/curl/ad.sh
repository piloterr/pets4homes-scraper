#!/usr/bin/env bash
# Pets4Homes Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/pets4homes/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.pets4homes.co.uk/classifieds/o4cqum-6i-kennel-club-registered-labrador-puppies-available-yellow-and-black-bristol/
