# Grafana + Prometheus: графики метрик

Отдельный комплект для метрик: Grafana с готовым источником Prometheus и dashboard `Docker overview`. Prometheus собирает метрики самого себя и Grafana каждые 5 секунд. Dashboard показывает доступность обоих сервисов, память и CPU.

Из корня репозитория:

```bash
cd grafana-prometheus
cp -n .env.example .env
docker compose up -d --build --wait
```

| Сервис | Адрес |
| --- | --- |
| Grafana | <http://127.0.0.1:3001> |
| Dashboard | <http://127.0.0.1:3001/d/docker-overview> |
| Prometheus | <http://127.0.0.1:9091> |

Вход: `admin` / `grafana-local-password`. Логин, пароль и порты меняются в `.env`.

На dashboard оба статуса должны показывать **OK**, а графики памяти и CPU — данные. Для CPU требуется несколько измерений. В Prometheus запрос `up` должен возвращать два значения `1`.

Проверка из папки `grafana-prometheus`:

```bash
curl --fail http://127.0.0.1:3001/api/health
curl --fail --get --data-urlencode 'query=up' http://127.0.0.1:9091/api/v1/query
docker compose ps
```

Настройки Grafana сохраняются в `grafana-data`, метрики — в `prometheus-data`. Срок хранения задаётся `PROMETHEUS_RETENTION_TIME`, по умолчанию 7 дней. Логин и пароль администратора применяются при первом запуске с пустым хранилищем; пароль существующего пользователя меняется в Grafana.

Для новых установок `.env.example` задаёт имя проекта `grafana-prometheus`. Если комплект уже запускался до переименования папки, сохрани `COMPOSE_PROJECT_NAME=grafana` в локальном `.env`, чтобы использовать существующие контейнеры и volumes.

Источники и dashboard задаются файлами `provisioning/` и `dashboards/`; изменения dashboard в UI могут быть заменены при обновлении файла.

```bash
docker compose logs -f
docker compose down
```

`down` сохраняет данные; `down -v` удаляет настройки и метрики. Образы используют `latest`, обновления проверяются при сборке. Порты опубликованы на `127.0.0.1`, `.env` исключён из Git и контекста сборки.

Другие независимые варианты: [только логи](../grafana-loki/README.md), [метрики и логи вместе](../grafana-all/README.md).

Документация: <https://grafana.com/docs/grafana/latest/administration/provisioning/>.
