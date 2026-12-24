#!/usr/bin/env bash
set -euo pipefail

DURATION="${MAINTENANCE_DURATION:-5 minutes}"
# When maintenance starts, ISO 8601 with a timezone, e.g. 2026-01-31T20:00:00+11:00
START="${MAINTENANCE_START:-}"

if [[ -n "$START" ]] && ! [[ "$START" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}(:[0-9]{2})?(Z|[+-][0-9]{2}:[0-9]{2})$ ]]; then
  echo "MAINTENANCE_START must look like 2026-01-31T20:00:00+11:00 (got: $START)" >&2
  exit 1
fi
if [[ -z "$START" ]]; then
  echo "Warning: MAINTENANCE_START is not set, so the page will not show a start time" >&2
fi

rm -rf dist
cp -r public dist

sed -i.bak -e "s/__MAINTENANCE_DURATION__/${DURATION}/g" -e "s/__MAINTENANCE_START__/${START}/g" dist/index.html
rm -f dist/index.html.bak
