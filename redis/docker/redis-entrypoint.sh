#!/bin/sh
set -eu

: "${REDIS_PASSWORD:?REDIS_PASSWORD is required}"

exec /usr/local/bin/docker-entrypoint.sh redis-server --requirepass "$REDIS_PASSWORD" "$@"
