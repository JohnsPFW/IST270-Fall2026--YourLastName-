#!/usr/bin/env bash
set -euo pipefail
for attempt in {1..30}; do
  if pg_isready -q && psql -X -v ON_ERROR_STOP=1 -Atqc 'SELECT 1' >/dev/null; then
    break
  fi
  if [ "$attempt" -eq 30 ]; then
    printf 'Database unavailable. Rebuild the Codespace container and retry.\n' >&2
    exit 1
  fi
  sleep 1
done
psql -X -v ON_ERROR_STOP=1 -c 'SELECT current_database(), current_user, version();'
for attempt in {1..30}; do
  if curl --fail --silent --output /dev/null http://pgadmin:5050/misc/ping; then
    printf '\nPostgreSQL and pgAdmin are ready. Open port 5050 in the Ports panel.\n'
    exit 0
  fi
  sleep 1
done
printf 'PostgreSQL is ready, but pgAdmin is still starting. Wait, then rerun this script.\n' >&2
exit 1
