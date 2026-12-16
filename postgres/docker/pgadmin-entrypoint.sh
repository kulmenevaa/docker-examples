#!/bin/sh
set -eu

: "${POSTGRES_DB:?POSTGRES_DB is required}"
: "${POSTGRES_USER:?POSTGRES_USER is required}"
: "${POSTGRES_PASSWORD:?POSTGRES_PASSWORD is required}"
: "${PGADMIN_DEFAULT_EMAIL:?PGADMIN_DEFAULT_EMAIL is required}"
: "${PGADMIN_SERVER_JSON_FILE:?PGADMIN_SERVER_JSON_FILE is required}"

if ! jq -en --arg db "$POSTGRES_DB" --arg user "$POSTGRES_USER" --arg password "$POSTGRES_PASSWORD" \
    '[$db, $user, $password] | all(.[]; test("[\r\n]") | not)' > /dev/null; then
    echo "PostgreSQL connection values must not contain line breaks" >&2
    exit 1
fi

umask 077
storage="/var/lib/pgadmin/storage/$(printf '%s' "$PGADMIN_DEFAULT_EMAIL" | tr '@' '_')"
mkdir -p "$storage"

escape_pgpass() {
    printf '%s' "$1" | sed 's/\\/\\\\/g; s/:/\\:/g'
}

printf 'postgres:5432:%s:%s:%s\n' \
    "$(escape_pgpass "$POSTGRES_DB")" \
    "$(escape_pgpass "$POSTGRES_USER")" \
    "$(escape_pgpass "$POSTGRES_PASSWORD")" > "$storage/.pgpass"
chmod 600 "$storage/.pgpass"

jq -n --arg db "$POSTGRES_DB" --arg user "$POSTGRES_USER" \
    '{Servers: {"1": {Name: "postgres", Group: "Local", Host: "postgres", Port: 5432,
      MaintenanceDB: $db, Username: $user,
      ConnectionParameters: {sslmode: "prefer", passfile: ".pgpass"}}}}' \
    > "$PGADMIN_SERVER_JSON_FILE"

exec /entrypoint.sh "$@"
