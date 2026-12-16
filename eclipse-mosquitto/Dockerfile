FROM eclipse-mosquitto:latest AS mosquitto

COPY docker/mosquitto.conf /mosquitto/config/mosquitto.conf
COPY --chmod=755 docker/mosquitto-entrypoint.sh /usr/local/bin/mosquitto-entrypoint.sh
COPY --chmod=755 docker/mosquitto-healthcheck.sh /usr/local/bin/mosquitto-healthcheck.sh

ENTRYPOINT ["/usr/local/bin/mosquitto-entrypoint.sh"]
CMD ["mosquitto", "-c", "/mosquitto/config/mosquitto.conf"]

FROM ghcr.io/thomasnordquist/mqtt-explorer:latest AS mqtt-explorer

USER root
RUN apk add --no-cache jq
COPY --chmod=755 docker/mqtt-explorer-entrypoint.sh /usr/local/bin/mqtt-explorer-entrypoint.sh
USER mqttexplorer

ENTRYPOINT ["/usr/bin/dumb-init", "--", "/usr/local/bin/mqtt-explorer-entrypoint.sh"]
CMD ["node", "dist/src/server.js"]
