#!/bin/sh
set -eu

: "${MQTT_USER:?MQTT_USER is required}"
: "${MQTT_PASSWORD:?MQTT_PASSWORD is required}"

umask 077
mosquitto_passwd -b -c /mosquitto/config/passwords "$MQTT_USER" "$MQTT_PASSWORD"
chown mosquitto:mosquitto /mosquitto/config/passwords
chmod 600 /mosquitto/config/passwords

exec /docker-entrypoint.sh "$@"
