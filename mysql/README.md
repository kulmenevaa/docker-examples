# MySQL + phpMyAdmin

MySQL с хранением данных в volume `mysql-data` и phpMyAdmin с автоматическим подключением к этому серверу под пользователем `root`.

Из корня репозитория:

```bash
cd mysql
cp -n .env.example .env
docker compose up -d --build --wait
```

| Сервис | Адрес |
| --- | --- |
| MySQL на хосте | `127.0.0.1:3306` |
| phpMyAdmin | <http://127.0.0.1:8082> |
| MySQL в сети Compose | `mysql:3306` |

Для приложения: база `app`, пользователь `app`, пароль `mysql-local-password`. Пароль `root`: `mysql-root-local-password`.

phpMyAdmin получает хост и пароль `root` из Compose; вводить подключение в интерфейсе не нужно. Сессии сохраняются в отдельном volume. Параметры находятся в `.env`.

Переменные `MYSQL_*` инициализируют базу и пользователей только при первом запуске с пустым volume. Для существующей базы меняй пользователей через SQL или phpMyAdmin и синхронизируй `.env`.

Оба базовых образа используют `latest`, обновления проверяются при сборке.

```bash
docker compose ps
docker compose logs -f
docker compose down
```

`down` сохраняет данные; `down -v` удаляет базу и сессии phpMyAdmin. Порты опубликованы на `127.0.0.1`, `.env` исключён из Git и контекста сборки.

Параметры phpMyAdmin: <https://hub.docker.com/_/phpmyadmin>.
