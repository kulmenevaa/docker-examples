FROM composer:latest

ENV COMPOSER_HOME=/tmp/composer
ENV COMPOSER_CACHE_DIR=/tmp/composer-cache

RUN mkdir -p /tmp/composer-cache && chmod 1777 /tmp/composer-cache

WORKDIR /app
