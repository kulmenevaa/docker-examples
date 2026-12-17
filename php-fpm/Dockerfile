FROM php:fpm AS php-fpm

RUN apt-get purge -y --auto-remove $PHPIZE_DEPS \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /var/www/html
COPY app/index.php ./index.php

FROM nginx:latest AS nginx

COPY docker/default.conf /etc/nginx/conf.d/default.conf
