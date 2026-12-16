#!/bin/sh
set -eu

mosquitto_sub -h 127.0.0.1 -u "$MQTT_USER" -P "$MQTT_PASSWORD" \
    -t '$SYS/broker/version' -C 1 -W 5 > /dev/null
