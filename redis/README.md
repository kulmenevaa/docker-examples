# Redis + Redis Insight

Redis с паролем, сохранением данных через AOF и volume `redis-data`. Для Redis Insight заданы параметры подключения `redis-local` к этому Redis; настройки интерфейса сохраняются в отдельном volume.

Из корня репозитория:

```bash
cd redis
cp -n .env.example .env
docker compose up -d --build --wait
```

| Сервис | Адрес |
| --- | --- |
| Redis на хосте | `127.0.0.1:6379` |
| Redis Insight | <http://127.0.0.1:5540> |
| Redis в сети Compose | `redis:6379` |

Пользователь: `default`, пароль: `redis-local-password`. Пароль и порты меняются в `.env`. При первом открытии Redis Insight покажет условия использования. После их принятия подключение `redis-local` импортируется автоматически — адрес и пароль вводить не нужно.

Оба базовых образа используют `latest`, обновления проверяются при сборке. После изменения `.env` повтори команду запуска.

```bash
docker compose ps
docker compose logs -f
docker compose down
```

`down` сохраняет данные; `down -v` удаляет данные Redis и настройки Redis Insight. Порты опубликованы на `127.0.0.1`, `.env` исключён из Git и контекста сборки.

Автонастройка Redis Insight: <https://hub.docker.com/r/redis/redisinsight>.
