#!/bin/sh
set -eu

if [ "${1:-}" = "php-fpm" ]; then
    php artisan optimize:clear

    if [ "${RUN_MIGRATIONS:-false}" = "true" ]; then
        php artisan migrate --force
    fi
fi

exec "$@"
