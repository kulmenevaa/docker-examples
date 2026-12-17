FROM php:latest AS php-cli

RUN apt-get purge -y --auto-remove $PHPIZE_DEPS \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY app/worker.php ./worker.php

CMD ["php", "/app/worker.php"]

FROM nginx:latest AS nginx

COPY html/index.html /usr/share/nginx/html/index.html
