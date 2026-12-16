# Nginx

Статическая страница проверки Nginx, HTTP healthcheck и статистика соединений.

Из корня репозитория:

```bash
cd nginx
cp -n .env.example .env
docker compose up -d --build --wait
```

- Страница проверки: <http://127.0.0.1:8084>.
- Проверка HTTP: <http://127.0.0.1:8084/health>.
- Статистика: <http://127.0.0.1:8084/nginx_status>.

Страница запрашивает `/health` и показывает результат. Порт задаётся в `.env` через `NGINX_PORT`.

Используется `nginx:latest`, обновления проверяются при сборке. `.env` исключён из Git и контекста сборки.

```bash
docker compose ps
docker compose logs -f
docker compose down
```
