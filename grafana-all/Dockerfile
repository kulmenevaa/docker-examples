FROM grafana/grafana:latest AS grafana

COPY provisioning/ /etc/grafana/provisioning/
COPY dashboards/ /etc/grafana/dashboards/

FROM prom/prometheus:latest AS prometheus

COPY prometheus/prometheus.yml /etc/prometheus/prometheus.yml

FROM grafana/loki:latest AS loki-binary

FROM alpine:latest AS loki

RUN mkdir -p /loki && chown 10001:10001 /loki
COPY --from=loki-binary /usr/bin/loki /usr/local/bin/loki
COPY loki/config.yml /etc/loki/config.yml

USER 10001:10001
WORKDIR /loki
EXPOSE 3100
ENTRYPOINT ["/usr/local/bin/loki"]
CMD ["-config.file=/etc/loki/config.yml", "-config.expand-env=true"]

FROM grafana/alloy:latest AS alloy

USER root
RUN apt-get update \
    && apt-get install -y --no-install-recommends curl \
    && rm -rf /var/lib/apt/lists/*
COPY alloy/config.alloy /etc/alloy/config.alloy
