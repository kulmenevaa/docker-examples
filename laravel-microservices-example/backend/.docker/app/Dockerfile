FROM php:8.3-fpm

ARG APP_ENV=production
ENV APP_ENV=${APP_ENV} \
    COMPOSER_ALLOW_SUPERUSER=1 \
    XDEBUG_MODE=off

COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      git unzip libonig-dev libxml2-dev libzip-dev \
 && docker-php-ext-configure pcntl --enable-pcntl \
 && docker-php-ext-install -j$(nproc) \
      bcmath dom mbstring opcache pcntl pdo pdo_mysql xml zip \
 && rm -rf /var/lib/apt/lists/*

RUN if [ "${APP_ENV}" = "local" ]; then \
    pecl install xdebug && docker-php-ext-enable xdebug; \
fi

COPY ./.docker/app/entrypoint.sh /usr/local/bin/app-entrypoint.sh
COPY ./.docker/app/php.ini ${PHP_INI_DIR}/conf.d/zz-php.ini
COPY ./.docker/app/php-fpm.conf ${PHP_INI_DIR}-fpm.d/zz-php-fpm.conf

ARG STAGE
WORKDIR /var/www/html
COPY ./${STAGE} /var/www/html

RUN if [ "${APP_ENV}" = "local" ]; then \
    composer install --no-interaction --prefer-dist; \
else \
    composer install --no-dev --no-interaction --prefer-dist --optimize-autoloader; \
fi

RUN chown -R www-data:www-data storage bootstrap/cache \
 && chmod -R ug+rwX storage bootstrap/cache

ENTRYPOINT ["sh", "/usr/local/bin/app-entrypoint.sh"]
CMD ["php-fpm"]
