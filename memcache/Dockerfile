FROM memcached:latest AS memcached

USER root
RUN apt-get update \
    && apt-get install -y --no-install-recommends netcat-openbsd \
    && rm -rf /var/lib/apt/lists/*
USER memcache

FROM robinn/phpcacheadmin:latest AS phpcacheadmin
