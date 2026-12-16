# RabbitMQ + Management UI

RabbitMQ запускается со встроенным веб-интерфейсом Management UI. Он управляет этим же брокером; отдельное подключение создавать не нужно.

Из корня репозитория:

```bash
cd rabbitmq
cp -n .env.example .env
docker compose up -d --build --wait
```

| Сервис | Адрес |
| --- | --- |
| AMQP на хосте | `127.0.0.1:5672` |
| Management UI | <http://127.0.0.1:15672> |
| AMQP в сети Compose | `rabbitmq:5672` |

Логин: `admin`, пароль: `rabbitmq-local-password`, virtual host: `/`. Значения задаются в `.env`.

Имя хоста брокера закреплено, поэтому данные в volume `rabbitmq-data` сохраняются при пересоздании контейнера. Начальные логин, пароль и virtual host применяются при первом запуске с пустым volume; существующих пользователей меняй через Management UI.

Используется `rabbitmq:latest`, плагин management включается при сборке. Команда запуска проверяет обновления базового образа.

```bash
docker compose ps
docker compose logs -f
docker compose down
```

`down` сохраняет данные; `down -v` удаляет их. Порты опубликованы на `127.0.0.1`, `.env` исключён из Git и контекста сборки.

Плагин: <https://www.rabbitmq.com/docs/management>.
