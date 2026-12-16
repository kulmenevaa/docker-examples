# Grafana + Loki: просмотр логов

Отдельный комплект для логов: Grafana, Loki и Grafana Alloy. Alloy читает stdout/stderr Docker-контейнеров этого Compose-проекта и отправляет записи в Loki. Источник Loki и dashboard `Docker logs` уже настроены.

Из корня репозитория:

```bash
cd grafana-loki
cp -n .env.example .env
docker compose up -d --build --wait
```

| Сервис | Адрес |
| --- | --- |
| Grafana | <http://127.0.0.1:3002> |
| Dashboard логов | <http://127.0.0.1:3002/d/docker-logs> |
| Loki API | <http://127.0.0.1:3100> |
| Alloy | <http://127.0.0.1:12345> |

Вход: `admin` / `grafana-local-password`. Логин, пароль и порты меняются в `.env`.

## Проверка логов

1. Войди в Grafana: на главной странице откроется `Docker logs`.
2. Дождись первого сбора логов и обновления панели.
3. Для поиска открой **Explore**, выбери источник **Loki** и выполни `{job="docker"}`.
4. Только логи Grafana: `{job="docker", service="grafana"}`.

Проверка из папки `grafana-loki`:

```bash
curl --fail http://127.0.0.1:3100/ready
curl --fail http://127.0.0.1:12345/-/ready
curl --fail --get --data-urlencode 'query={job="docker"}' --data-urlencode 'limit=10' http://127.0.0.1:3100/loki/api/v1/query_range
docker compose ps
```

Ожидается HTTP 200 и записи логов в ответе Loki после первого сбора.

## Настройки и хранение

Alloy фильтрует контейнеры по метке текущего `COMPOSE_PROJECT_NAME`; запуск с `docker compose -p ...` также учитывается. Логи содержат метки `service`, `container`, `compose_project` и `job="docker"`.

Для чтения логов в Alloy подключается Docker socket с `:ro`; путь задаётся `DOCKER_SOCKET_PATH`. Пометка `:ro` не ограничивает методы Docker API, поэтому сокет предоставляется только контейнеру Alloy.

Настройки Grafana сохраняются в `grafana-data`, логи — в `loki-data`, позиции чтения — в `alloy-data`. `LOKI_RETENTION_PERIOD` задаёт срок хранения логов: по умолчанию `168h` (7 дней), минимум `24h`.

Логин и пароль применяются при первом запуске с пустым хранилищем Grafana. Изменения dashboard в UI могут быть заменены при обновлении файла в `dashboards/`.

```bash
docker compose logs -f
docker compose down
```

`down` сохраняет данные; `down -v` удаляет настройки, логи и позиции чтения. Образы используют `latest`, обновления проверяются при сборке. Порты опубликованы на `127.0.0.1`, `.env` исключён из Git и контекста сборки.

Другие независимые варианты: [графики метрик](../grafana-prometheus/README.md), [метрики и логи вместе](../grafana-all/README.md).

Документация: <https://grafana.com/docs/loki/latest/setup/install/docker/>, <https://grafana.com/docs/alloy/latest/reference/components/loki/loki.source.docker/>.
