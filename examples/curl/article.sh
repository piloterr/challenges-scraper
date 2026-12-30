#!/usr/bin/env bash
# Challenges Article API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./article.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/challenges/article" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.challenges.fr/entreprise/des-prix-inferieurs-de-90-a-95-en-chine-le-boom-des-diamants-de-synthese-secoue-lindustrie-mondiale-des-pierres-naturelles_647793
