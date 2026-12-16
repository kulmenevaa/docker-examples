#!/bin/sh
set -eu

: "${MQTT_USER:?MQTT_USER is required}"
: "${MQTT_PASSWORD:?MQTT_PASSWORD is required}"

umask 077
mkdir -p /app/data
settings=/app/data/settings.json

if [ ! -f "$settings" ]; then
    printf '{}\n' > "$settings"
fi

temporary=$(mktemp /app/data/settings.XXXXXX)
trap 'rm -f "$temporary"' EXIT

jq --arg user "$MQTT_USER" --arg password "$MQTT_PASSWORD" \
    '.ConnectionManager_connections.mosquitto = {
      configVersion: 1, id: "mosquitto", type: "mqtt", name: "mosquitto-local",
      host: "mosquitto", port: 1883, protocol: "mqtt", encryption: false,
      certValidation: true, clientId: "mqtt-explorer-local", username: $user, password: $password,
      subscriptions: [{topic: "#", qos: 0}, {topic: "$SYS/#", qos: 0}]
    }' "$settings" > "$temporary"
mv "$temporary" "$settings"

exec "$@"
