FROM mysql:latest AS mysql

FROM phpmyadmin:latest AS phpmyadmin

RUN apt-get purge -y --auto-remove $PHPIZE_DEPS \
    && rm -rf /var/lib/apt/lists/*
