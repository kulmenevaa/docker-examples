ARG POSTGRES_VERSION=latest
FROM postgres:${POSTGRES_VERSION} AS postgres

FROM dpage/pgadmin4:latest AS pgadmin

USER root

RUN apk add --no-cache jq

COPY --chmod=755 docker/pgadmin-entrypoint.sh /usr/local/bin/pgadmin-entrypoint.sh

USER 5050

ENTRYPOINT ["/usr/local/bin/pgadmin-entrypoint.sh"]
