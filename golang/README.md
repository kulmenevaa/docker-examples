# Go HTTP server

Простой HTTP-сервер Go из `app/main.go`. Он отдаёт HTML-страницу с версией Go и именем контейнера, а также JSON для healthcheck.

Из корня репозитория:

```bash
cd golang
cp -n .env.example .env
docker compose up -d --build --wait
```

- Страница проверки: <http://127.0.0.1:8088>.
- Проверка в JSON: <http://127.0.0.1:8088/health>.

Порт задаётся в `.env` через `GOLANG_PORT`. Сервер внутри контейнера слушает `8080`.

Сборка использует `golang:latest`. Готовый бинарник копируется в `alpine:latest` и запускается от пользователя без прав root. Сторонних Go-зависимостей нет.

```bash
curl --fail http://127.0.0.1:8088/health
docker compose ps
docker compose logs -f
docker compose down
```

Проверка успешна, если `/health` возвращает HTTP 200 и `"status":"ok"`. После изменения кода повтори команду запуска с `--build`. `.env` исключён из Git и контекста сборки.
