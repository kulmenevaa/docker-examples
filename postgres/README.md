# PostgreSQL + pgAdmin

PostgreSQL и pgAdmin с заранее добавленным сервером `postgres`. Данные PostgreSQL и настройки pgAdmin хранятся в отдельных томах.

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

`POSTGRES_DB`, `POSTGRES_USER` и `POSTGRES_PASSWORD` задают базу, пользователя и пароль при первом запуске с пустым volume. `PGADMIN_EMAIL` и `PGADMIN_PASSWORD` создают учётную запись pgAdmin при первом запуске. Для существующих данных меняй пользователей и пароли в самих сервисах и синхронизируй `.env`.

Тег образа PostgreSQL задаётся через `POSTGRES_VERSION` в `.env`, например `POSTGRES_VERSION=18`. Если значение пустое или переменная отсутствует, используется `postgres:latest`. pgAdmin использует `dpage/pgadmin4:latest`. Обновления проверяются при сборке. Volume PostgreSQL монтируется в `/var/lib/postgresql`.

Если `POSTGRES_VERSION` задана, имя тома PostgreSQL имеет формат `<проект>-<версия>-data`, например `postgres-18-data`. При пустой или отсутствующей `POSTGRES_VERSION` используется том `postgres-data`. Если при смене тега Docker создаст новый том, данные из предыдущего тома нужно перенести отдельно.

```bash
docker compose ps
docker compose logs -f
docker compose down
```

`down` сохраняет данные; `down -v` удаляет базу и настройки pgAdmin. Порты опубликованы на `127.0.0.1`, `.env` исключён из Git и контекста сборки.

Документация: <https://hub.docker.com/_/postgres>, <https://www.pgadmin.org/docs/pgadmin4/latest/container_deployment.html>.
