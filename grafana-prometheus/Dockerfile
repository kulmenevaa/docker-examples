FROM grafana/grafana:latest AS grafana

COPY provisioning/ /etc/grafana/provisioning/
COPY dashboards/ /etc/grafana/dashboards/

FROM prom/prometheus:latest AS prometheus

COPY prometheus/prometheus.yml /etc/prometheus/prometheus.yml
