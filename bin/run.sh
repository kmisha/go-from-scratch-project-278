#!/bin/sh
set -eu

if [ -n "${DATABASE_URL:-}" ]; then
    goose -dir /app/db/migrations postgres "$DATABASE_URL" up
fi

exec /app/bin/app
