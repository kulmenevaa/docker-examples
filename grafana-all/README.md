# Grafana: метрики и логи вместе

Grafana с готовыми источниками данных Prometheus и Loki и dashboard `Docker overview`. Prometheus собирает метрики Grafana, Loki, Alloy и самого себя каждые 5 секунд. Alloy читает Docker-логи контейнеров этого Compose-проекта и отправляет их в Loki.

Из корня репозитория:

```bash
cd grafana-all
cp -n .env.example .env
docker compose up -d --build --wait
```

| Сервис | Адрес |
| --- | --- |
| Grafana | <http://127.0.0.1:3003> |
| Готовый dashboard | <http://127.0.0.1:3003/d/docker-overview> |
| Prometheus | <http://127.0.0.1:9093> |
| Loki API | <http://127.0.0.1:3101> |
| Alloy | <http://127.0.0.1:12346> |

Вход в Grafana: `admin` / `grafana-local-password`. Логин, пароль и порты задаются в `.env`.

## Проверка в интерфейсе

1. Войди в Grafana: на главной странице откроется `Docker overview`.
2. Дождись первого сбора метрик: статусы Grafana, Prometheus, Loki и Alloy должны показывать **OK**.
3. На графиках памяти и CPU должны появиться данные процессов. Для CPU требуется несколько измерений.
4. Внизу dashboard находится панель **Docker-логи** с логами этого комплекта.
5. Для поиска открой **Explore**, выбери источник **Loki** и выполни `{job="docker"}`. Только логи Grafana: `{job="docker", service="grafana"}`.
6. В Prometheus открой **Query** и выполни `up`: все четыре сервиса должны иметь значение `1`.

Источники данных используют внутренние адреса `http://prometheus:9090` и `http://loki:3100`. Компоненты комплекта подключаются друг к другу через сеть Compose.

## Сбор логов

Alloy обнаруживает контейнеры по метке `com.docker.compose.project` и читает их stdout/stderr через Docker API. В логи добавляются метки `service`, `container`, `compose_project` и `job="docker"`.

По умолчанию собираются контейнеры текущего Compose-проекта. Фильтр автоматически учитывает `COMPOSE_PROJECT_NAME` и запуск с `docker compose -p ...`. Конфигурация фильтра и сбора находится в `alloy/config.alloy`.

Для чтения логов в Alloy подключается Docker socket с `:ro`; путь на хосте задаётся через `DOCKER_SOCKET_PATH`. Эта пометка не ограничивает методы Docker API, поэтому сокет предоставляется только контейнеру Alloy. Позиции чтения хранятся в отдельном volume и сохраняются при перезапуске.

Loki использует локальное файловое хранилище в volume `loki-data`. Срок хранения логов задаётся `LOKI_RETENTION_PERIOD`, по умолчанию `168h` (7 дней); минимальное значение — `24h`. API Loki доступен без отдельной авторизации на `127.0.0.1`.

## Проверка из терминала

Команды выполняются из папки `grafana-all`:

```bash
curl --fail http://127.0.0.1:3003/api/health
curl --fail http://127.0.0.1:9093/-/ready
curl --fail http://127.0.0.1:3101/ready
curl --fail http://127.0.0.1:12346/-/ready
curl --fail --get --data-urlencode 'query=up' http://127.0.0.1:9093/api/v1/query
curl --fail --get --data-urlencode 'query={job="docker"}' --data-urlencode 'limit=10' http://127.0.0.1:3101/loki/api/v1/query_range
docker compose ps
```

`/api/health` должен вернуть `"database":"ok"`, readiness компонентов — HTTP 200, а запрос `up` — четыре результата со значением `1`. Запрос к Loki должен вернуть записи логов после их первого сбора.

Настройки Grafana хранятся в `grafana-data`, метрики — в `prometheus-data`, логи — в `loki-data`, позиции чтения — в `alloy-data`. Срок хранения метрик задаётся `PROMETHEUS_RETENTION_TIME`, по умолчанию 7 дней.

Начальные логин и пароль администратора применяются при создании пустого хранилища Grafana. Для существующей установки пароль меняется в Grafana. Dashboard и источник данных задаются файлами в `dashboards/` и `provisioning/`; изменения dashboard в UI могут быть заменены при обновлении файла.

```bash
docker compose logs -f
docker compose down
```

Базовые образы используют `latest`, обновления проверяются при сборке. `down` сохраняет данные; `down -v` удаляет настройки, метрики, логи и позиции чтения. Порты опубликованы на `127.0.0.1`, `.env` исключён из Git и контекста сборки.

Документация: <https://grafana.com/docs/grafana/latest/administration/provisioning/>, <https://grafana.com/docs/loki/latest/setup/install/docker/>, <https://grafana.com/docs/alloy/latest/reference/components/loki/loki.source.docker/>.

Другие независимые варианты: [только графики метрик](../grafana-prometheus/README.md), [только логи](../grafana-loki/README.md).
