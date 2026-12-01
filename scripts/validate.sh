#!/bin/bash
# ValidateService: confirm the app is actually responding.
PORT=3000
URL="http://localhost:${PORT}/"

for i in {1..10}; do
  STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$URL" || true)
  # 2xx or 3xx (e.g. a redirect to /sessions/new) counts as healthy
  if [[ "$STATUS" =~ ^[23] ]]; then
    echo "App is up (HTTP $STATUS)"
    exit 0
  fi
  echo "Attempt $i: got '$STATUS', retrying in 5s..."
  sleep 5
done

echo "Validation failed: app did not respond at $URL"
exit 1