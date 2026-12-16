# PHP-FPM + Nginx

Nginx передаёт HTTP-запросы PHP-FPM. Страница показывает версию PHP, имя контейнера и SAPI `fpm-fcgi`. `/health` выполняется через PHP-FPM и возвращает JSON; проверка завершится ошибкой, если PHP-FPM недоступен.

Из корня репозитория:

```bash
cd php-fpm
cp -n .env.example .env
docker compose up -d --build --wait
```

- Страница: <http://127.0.0.1:8085>.
- Проверка PHP-FPM: <http://127.0.0.1:8085/health>.
- Внутри сети Compose PHP-FPM доступен по `php-fpm:9000` через FastCGI.

Внешний порт задаётся в `.env` через `PHP_FPM_PORT`. Порт FastCGI не публикуется на хосте.

Используются `nginx:latest` и `php:fpm` — актуальная версия официального PHP с FPM. Тег `php:latest` содержит CLI, поэтому для FPM используется плавающий тег `fpm`. Обновления проверяются при сборке.

```bash
docker compose ps
docker compose logs -f
docker compose down
```

`.env` исключён из Git и контекста сборки.
