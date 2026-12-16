# Composer + PHP CLI

Отдельный CLI-контейнер на основе `composer:latest`. PHP CLI входит в образ; Composer работает с проектом, подключённым в `/app`.

Из корня репозитория:

```bash
cd composer
cp -n .env.example .env
docker compose build
docker compose run --rm composer --version
```

Контейнер выполняет команду и завершает работу. Веб-интерфейс и постоянно работающий сервис для Composer не требуются.

## Проверка Composer и PHP

Команды выполняются из папки `composer`:

```bash
docker compose run --rm composer install
docker compose run --rm composer validate --strict
docker compose run --rm composer run check
docker compose run --rm --entrypoint php composer -v
```

В примере `app/` нет внешних пакетов: `install` создаёт autoloader и lock-файл, а `run check` запускает PHP-скрипт через Composer. Ожидается сообщение `OK — Composer запускает PHP CLI` и версия PHP.

Для своего проекта измени `COMPOSER_PROJECT_PATH` в `.env`: относительные пути считаются от папки `composer`, абсолютные пути тоже поддерживаются. Например, `COMPOSER_PROJECT_PATH=../php-project`. Изменения `composer.json`, `composer.lock` и `vendor/` сохраняются в подключённом каталоге на хосте.

`COMPOSER_UID` и `COMPOSER_GID` задают пользователя для создаваемых файлов. По умолчанию оба значения равны `1000`; свои можно посмотреть командами `id -u` и `id -g`.

Кэш пакетов хранится в volume `composer-cache`. Базовый образ использует `latest`, обновления проверяются при сборке. `.env` исключён из Git и контекста сборки.

```bash
docker compose down
```

`down -v` также удаляет кэш Composer. Файлы подключённого проекта сохраняются.

Документация: <https://hub.docker.com/_/composer>.
