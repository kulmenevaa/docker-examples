# Laravel Microservices Example

Пример Docker-окружения для нескольких самостоятельных Laravel-приложений и frontend:

- **Gateway** — направляет запросы в Users и Events.
- **Users** — пользователи и авторизация, собственная MySQL.
- **Events** — события, собственная MySQL.
- **Frontend** — статическая сборка, которую отдаёт nginx.

Корневой Compose подключает модули через `include`. Каждый модуль описывает свои
контейнеры, сети и volumes. Сервисы общаются по Docker DNS.

## Запуск

Нужен Docker Compose **2.20+**. Исходники приложений не входят в репозиторий:
добавьте Laravel-проекты в `backend/gateway`, `backend/users`, `backend/events`,
а frontend с `package-lock.json` и сборкой `npm run build` → `dist` — в `frontend`.
Сохраните Docker-конфигурации из этого репозитория.

Из корня проекта:

```sh
cp .env.example .env
cp backend/gateway/.env.example backend/gateway/.env
cp backend/users/.env.example backend/users/.env
cp backend/events/.env.example backend/events/.env

docker compose build

# Только для новых приложений с пустым APP_KEY:
docker compose run --rm --no-deps gateway-api php artisan key:generate --force
docker compose run --rm --no-deps users-api php artisan key:generate --force
docker compose run --rm --no-deps events-api php artisan key:generate --force

docker compose up -d
```

Корневой `.env` задаёт порты и параметры MySQL, включая отдельные пароли root.
Остальные настройки Laravel находятся в `.env` приложений. Существующие файлы
окружения не перезаписывайте. Пароли MySQL применяются при создании пустого volume.

## Использование

Локальные адреса: frontend — `http://localhost:80`, Gateway — `:81`,
Events — `:83`, Users — `:84`. Внутри Docker HTTP-сервисы используют порт `80`.
Frontend в браузере должен обращаться к публичному адресу Gateway.

phpMyAdmin (`http://localhost:8081`) запускается отдельно и требует входа:
`docker compose --profile tools up -d users-phpmyadmin`.

После изменения кода: `docker compose up -d --build`. Логи: `docker compose logs -f`.
MySQL и Laravel `storage` хранятся в volumes; `docker compose down` сохраняет данные.
При переходе со старых bind mounts перенесите нужные файлы `storage` в volumes.

Users и Events выполняют миграции после готовности MySQL. Ключи и сидеры
автоматически не запускаются; разовые CLI-команды проходят без миграций.
Workers для очередей и HTTPS добавляются отдельно.
