FROM nats:latest AS nats-binary

FROM alpine:latest AS nats

COPY --from=nats-binary /nats-server /usr/local/bin/nats-server
COPY docker/nats-server.conf /etc/nats/nats-server.conf

EXPOSE 4222 8222
CMD ["nats-server", "--config", "/etc/nats/nats-server.conf"]

FROM ghcr.io/nats-nui/nui:latest AS nui

RUN apk add --no-cache jq

COPY --chmod=755 docker/nui-entrypoint.sh /usr/local/bin/nui-entrypoint.sh

ENTRYPOINT ["/usr/local/bin/nui-entrypoint.sh"]
CMD ["--nats-cli-contexts=/nats-cli-contexts"]
