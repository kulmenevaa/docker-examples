# Примеры Grafana

Три независимых комплекта с готовыми подключениями и dashboard:

| Папка | Состав | Grafana |
| --- | --- | --- |
| [prometheus](prometheus/README.md) | Grafana + Prometheus, графики памяти и CPU | <http://127.0.0.1:3001> |
| [loki](loki/README.md) | Grafana + Loki + Alloy, Docker-логи | <http://127.0.0.1:3002> |
| [all](all/README.md) | Метрики и логи вместе | <http://127.0.0.1:3003> |

Например, из корня репозитория:

```bash
cd grafana/all
cp -n .env.example .env
docker compose up -d --build --wait
```

Вход: `admin` / `grafana-local-password`. Каждый комплект использует свои порты и volumes; их можно запускать одновременно.
