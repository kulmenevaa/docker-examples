FROM redis:latest AS redis

COPY --chmod=755 docker/redis-entrypoint.sh /usr/local/bin/redis-entrypoint.sh

ENTRYPOINT ["/usr/local/bin/redis-entrypoint.sh"]
CMD ["--appendonly", "yes"]

FROM redis/redisinsight:latest AS redisinsight
