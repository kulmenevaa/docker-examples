# PHP CLI + Nginx

PHP CLI выполняет фоновый `app/worker.php`. Каждые 5 секунд скрипт атомарно обновляет JSON в общем volume. Nginx отдаёт страницу, которая читает этот JSON и показывает состояние процесса.

Из корня репозитория:

```bash
cd php-cli
cp -n .env.example .env
docker compose up -d --build --wait
```

- Страница проверки: <http://127.0.0.1:8086>.
- Состояние CLI: <http://127.0.0.1:8086/status/status.json>.

При исправной работе страница показывает `OK`, SAPI `cli`, версию PHP и растущий счётчик `runs`. Если скрипт перестанет обновлять состояние более 15 секунд, страница покажет ошибку. Healthcheck CLI также проверяет свежесть данных.

Порт задаётся в `.env` через `PHP_CLI_PORT`. Nginx подключает volume с состоянием только для чтения.

```bash
docker compose logs -f php-cli
docker compose exec php-cli php -v
docker compose ps
docker compose down
```

Образы используют `latest`, обновления проверяются при сборке. `down` сохраняет последний статус в volume; `down -v` удаляет его. `.env` исключён из Git и контекста сборки.
