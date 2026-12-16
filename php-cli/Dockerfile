FROM php:latest AS php-cli

WORKDIR /app
COPY app/worker.php ./worker.php

CMD ["php", "/app/worker.php"]

FROM nginx:latest AS nginx

COPY html/index.html /usr/share/nginx/html/index.html
