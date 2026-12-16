# PostgreSQL + pgAdmin

PostgreSQL с хранением данных в volume `postgres-data` и pgAdmin с заранее добавленным сервером `postgres`. Настройки pgAdmin хранятся в отдельном volume.

Из корня репозитория:

```bash
cd postgres
cp -n .env.example .env
docker compose up -d --build --wait
```

| Сервис | Адрес |
| --- | --- |
| PostgreSQL на хосте | `127.0.0.1:5432` |
| pgAdmin | <http://127.0.0.1:5050> |
| PostgreSQL в сети Compose | `postgres:5432` |

База: `app`, пользователь: `app`, пароль: `postgres-local-password`.

Вход в pgAdmin: `admin@example.com` / `pgadmin-local-password`. В дереве `Local` уже добавлен сервер `postgres`; пароль подключения передаётся через файл pgpass. Адрес, база и пользователь настраиваются автоматически при старте pgAdmin из `.env`.

`POSTGRES_*` создают базу и пользователя при первом запуске с пустым volume. `PGADMIN_EMAIL` и `PGADMIN_PASSWORD` создают учётную запись pgAdmin при первом запуске. Для существующих данных меняй пользователей и пароли в самих сервисах и синхронизируй `.env`.

Оба базовых образа используют `latest`, обновления проверяются при сборке. Volume PostgreSQL монтируется в `/var/lib/postgresql`, как требует актуальный официальный образ.

```bash
docker compose ps
docker compose logs -f
docker compose down
```

`down` сохраняет данные; `down -v` удаляет базу и настройки pgAdmin. Порты опубликованы на `127.0.0.1`, `.env` исключён из Git и контекста сборки.

Документация: <https://hub.docker.com/_/postgres>, <https://www.pgadmin.org/docs/pgadmin4/latest/container_deployment.html>.
