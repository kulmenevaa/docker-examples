FROM php:fpm AS php-fpm

WORKDIR /var/www/html
COPY app/index.php ./index.php

FROM nginx:latest AS nginx

COPY docker/default.conf /etc/nginx/conf.d/default.conf
