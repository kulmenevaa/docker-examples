# Kafka + Kafbat UI

Один брокер Kafka в режиме KRaft с хранением данных в volume `kafka-data`. Kafbat UI заранее подключён к кластеру `kafka-local`. Используется PLAINTEXT без логина и пароля.

Из корня репозитория:

```bash
cd kafka
cp -n .env.example .env
docker compose up -d --build --wait
```

| Сервис | Адрес |
| --- | --- |
| Kafka для приложений на хосте | `localhost:9092` |
| Kafbat UI | <http://127.0.0.1:8083> |
| Kafka в сети Compose | `kafka:29092` |

Внешний и внутренний listener настроены отдельно: UI использует `kafka:29092`, приложения на хосте — `localhost:9092`.

В `.env` можно изменить:

- `KAFKA_BIND_ADDRESS` — адрес публикации порта, по умолчанию `127.0.0.1`.
- `KAFKA_PORT` — внешний порт. Он также подставляется в advertised listener.
- `KAFKA_ADVERTISED_HOST` — адрес, доступный внешним клиентам, по умолчанию `localhost`.
- `KAFKA_UI_PORT` — адрес и порт интерфейса.
- `KAFKA_CLUSTER_ID` — идентификатор кластера. Сохраняй его при повторных запусках с тем же volume.

Оба базовых образа используют `latest`, обновления проверяются при сборке. После изменения `.env` повтори команду запуска.

```bash
docker compose ps
docker compose logs -f
docker compose down
```

`down` сохраняет данные; `down -v` удаляет топики, сообщения и метаданные кластера. `.env` исключён из Git и контекста сборки.

Примеры Kafka: <https://github.com/apache/kafka/tree/trunk/docker/examples>. Настройка Kafbat UI: <https://ui.docs.kafbat.io/configuration/misc-configuration-properties>.
