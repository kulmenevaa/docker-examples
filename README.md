# Docker examples

Независимые комплекты сервисов с веб-интерфейсами и готовыми подключениями:

| Папка | Сервис на хосте | Веб-интерфейс |
| --- | --- | --- |
| [nats](nats/README.md) | `127.0.0.1:4222` | [NUI](http://127.0.0.1:31311) |
| [rabbitmq](rabbitmq/README.md) | `127.0.0.1:5672` | [Management UI](http://127.0.0.1:15672) |
| [postgres](postgres/README.md) | `127.0.0.1:5432` | [pgAdmin](http://127.0.0.1:5050) |
| [mysql](mysql/README.md) | `127.0.0.1:3306` | [phpMyAdmin](http://127.0.0.1:8082) |
| [redis](redis/README.md) | `127.0.0.1:6379` | [Redis Insight](http://127.0.0.1:5540) |
| [kafka](kafka/README.md) | `localhost:9092` | [Kafbat UI](http://127.0.0.1:8083) |
| [nginx](nginx/README.md) | `127.0.0.1:8084` | [Проверка Nginx](http://127.0.0.1:8084) |
| [php-fpm](php-fpm/README.md) | FastCGI внутри Compose | [PHP-FPM через Nginx](http://127.0.0.1:8085) |
| [php-cli](php-cli/README.md) | Фоновый CLI-скрипт | [Состояние PHP CLI](http://127.0.0.1:8086) |
| [memcache](memcache/README.md) | `127.0.0.1:11211` | [phpCacheAdmin](http://127.0.0.1:8087/?dashboard=memcached) |
| [golang](golang/README.md) | `127.0.0.1:8088` | [Проверка Go](http://127.0.0.1:8088) |
| [eclipse-mosquitto](eclipse-mosquitto/README.md) | `127.0.0.1:1883` | [MQTT Explorer](http://127.0.0.1:8089) |
| [grpc](grpc/README.md) | `127.0.0.1:50051` | [grpcui](http://127.0.0.1:8090) |
| [grafana/prometheus](grafana/prometheus/README.md) | Prometheus: `127.0.0.1:9091` | [Grafana: графики метрик](http://127.0.0.1:3001) |
| [grafana/loki](grafana/loki/README.md) | Loki: `3100`, Alloy: `12345` на `127.0.0.1` | [Grafana: логи](http://127.0.0.1:3002) |
| [grafana/all](grafana/all/README.md) | Prometheus: `9093`, Loki: `3101`, Alloy: `12346` на `127.0.0.1` | [Grafana: метрики и логи](http://127.0.0.1:3003) |
| [composer](composer/README.md) | PHP CLI и Composer для подключённого проекта | `docker compose run --rm composer --version` |

В каждой папке есть `Dockerfile`, `docker-compose.yml`, `.env.example`, локальный `.env` и README с учётными данными. Файлы `.env` исключены из Git и контекста сборки. Порты комплектов между собой не пересекаются.

Выбери папку и выполни, например:

```bash
cd redis
cp -n .env.example .env
docker compose up -d --build --wait
```

Все базовые образы используют `latest`, для PHP-FPM используется плавающий тег `php:fpm` с актуальной версией FPM. `build.pull: true` проверяет обновления при сборке, поэтому для применения свежих образов повтори команду запуска с `--build`.

Данные сервисов с постоянным хранилищем сохраняются в именованных volumes. Memcached хранит кэш в памяти. `docker compose down` останавливает комплект с сохранением volumes; `docker compose down -v` удаляет их.

Скрипты подготовки конфигурации написаны на `sh`; Python-скриптов в примерах нет.

Composer запускается отдельной CLI-командой: из папки `composer` выполни `docker compose build`, затем `docker compose run --rm composer install`. Остальные комплекты запускаются командой `up` выше.

Три комплекта Grafana независимы: у каждого свои volumes, порты и настройки входа. Их можно запускать одновременно.

Результаты проверки образов и найденные уязвимости: [SECURITY_AUDIT.md](SECURITY_AUDIT.md).

Дополнительный проект: [Laravel microservices example](laravel-microservices-example/README.md).
