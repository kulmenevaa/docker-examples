#!/bin/sh
set -eu

: "${NATS_SERVER_NAME:?NATS_SERVER_NAME is required}"
: "${NATS_USER:?NATS_USER is required}"
: "${NATS_PASSWORD:?NATS_PASSWORD is required}"

mkdir -p /nats-cli-contexts
umask 077

jq -n \
    --arg description "$NATS_SERVER_NAME" \
    --arg url "nats://nats:4222" \
    --arg user "$NATS_USER" \
    --arg password "$NATS_PASSWORD" \
    '{description: $description, url: $url, user: $user, password: $password}' \
    > /nats-cli-contexts/nats.json

chown nui:nui /nats-cli-contexts/nats.json

exec /entrypoint.sh "$@"
