# Memcached + phpCacheAdmin

Memcached с заранее подключённым phpCacheAdmin. В интерфейсе доступны статистика сервера, просмотр, создание и удаление ключей.

Из корня репозитория:

```bash
cd memcache
cp -n .env.example .env
docker compose up -d --build --wait
```

| Сервис | Адрес |
| --- | --- |
| Memcached на хосте | `127.0.0.1:11211` |
| phpCacheAdmin | <http://127.0.0.1:8087/?dashboard=memcached> |
| Memcached в сети Compose | `memcached:11211` |

Подключение `memcache-local` уже настроено через `PCA_MEMCACHED_0_*`. Логин и пароль не требуются. Порты опубликованы на `127.0.0.1`; UDP отключён.

В `.env` задаются порты, объём памяти (`MEMCACHE_MEMORY_MB`) и лимит соединений (`MEMCACHE_MAX_CONNECTIONS`). Кэш хранится в памяти и очищается при остановке или пересоздании Memcached.

```bash
docker compose ps
docker compose logs -f
docker compose down
```

Оба базовых образа используют `latest`, обновления проверяются при сборке. `.env` исключён из Git и контекста сборки.

Параметры phpCacheAdmin: <https://github.com/RobiNN1/phpCacheAdmin#environment-variables>.
