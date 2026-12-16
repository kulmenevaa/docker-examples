# NATS + NUI

Два контейнера в одной сети Docker Compose:

- NATS с JetStream, авторизацией по логину и паролю и хранением сообщений в volume `nats-data`.
- NUI с сохранением настроек в volume `nui-data` и готовым подключением к этому NATS.

`Dockerfile` содержит две цели сборки: `nats` и `nui`.

## Запуск

Из корня репозитория:

```bash
cd nats
cp -n .env.example .env
docker compose up -d --build --wait
```

Локальный `.env` уже создан и исключён из Git. В нём можно изменить порты, логин, пароль и лимиты JetStream. Для паролей со знаком `$` используй одинарные кавычки: `NATS_PASSWORD='my$password'`.

Образы используют `latest`. При сборке Compose проверяет обновления базовых образов (`build.pull: true`).

По умолчанию доступны:

| Сервис | Адрес |
| --- | --- |
| NATS для приложений на хосте | `nats://127.0.0.1:4222` |
| NATS monitoring | <http://127.0.0.1:8222> |
| NUI | <http://127.0.0.1:31311> |

Учётные данные NATS по умолчанию: `nats` / `nats-local-password`.

В NUI автоматически добавляется подключение `nats` с адресом `nats://nats:4222` и учётными данными из `.env`. Открой его в интерфейсе. При пересоздании контейнера NUI подключение обновляется из `.env`.

Внутри сети Compose используй имя сервиса `nats` и порт `4222`, даже если внешний порт изменён. Другой контейнер можно подключить к сети `nats_default` (при стандартном `COMPOSE_PROJECT_NAME=nats`).

Порты опубликованы на `127.0.0.1`. Для доступа с других машин можно изменить адрес привязки в `.env`. У NUI и monitoring нет настроенной авторизации HTTP; при внешнем доступе им нужна защита через reverse proxy.

## Проверка и управление

Команды выполняются из папки `nats`:

```bash
docker compose config --quiet
docker compose ps
curl --fail 'http://127.0.0.1:8222/healthz?js-enabled-only=true'
docker compose logs -f nats nui
```

После изменения `.env` примени настройки:

```bash
docker compose up -d --build --wait
```

Остановить контейнеры с сохранением данных:

```bash
docker compose down
```

Команда `docker compose down -v` также удаляет сообщения JetStream и настройки NUI.

Автоимпорт подключений NUI: <https://natsnui.app/help/>.
