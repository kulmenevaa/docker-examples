# Eclipse Mosquitto + MQTT Explorer

MQTT-брокер Mosquitto с авторизацией и сохранением сообщений в volume. MQTT Explorer работает в браузере и содержит готовый профиль `mosquitto-local` с адресом `mosquitto:1883`.

Из корня репозитория:

```bash
cd eclipse-mosquitto
cp -n .env.example .env
docker compose up -d --build --wait
```

| Сервис | Адрес |
| --- | --- |
| MQTT на хосте | `127.0.0.1:1883` |
| MQTT Explorer | <http://127.0.0.1:8089> |
| MQTT внутри Compose | `mosquitto:1883` |

Учётные данные из `.env`:

- Брокер: `mqtt` / `mosquitto-local-password`.
- Веб-интерфейс: `admin` / `mqtt-ui-local-password`.

Открой MQTT Explorer, войди и выбери профиль `mosquitto-local`. Нажми Connect. Уже настроены подписки `#` и `$SYS/#`; можно смотреть темы и публиковать сообщения. Браузер общается с MQTT Explorer, а его сервер подключается к Mosquitto по TCP, поэтому отдельный MQTT WebSocket listener не нужен.

Профиль обновляется из `.env` при запуске контейнера. Другие профили в файле настроек сохраняются. Пароль брокера также применяется при запуске. Для сохранения MQTT-сообщения между перезапусками публикуй его с флагом retained или используй постоянную MQTT-сессию.

```bash
docker compose ps
docker compose logs -f
docker compose down
```

Оба базовых образа используют `latest`, обновления проверяются при сборке. `down` сохраняет данные; `down -v` удаляет сообщения и настройки MQTT Explorer. Порты опубликованы на `127.0.0.1`, `.env` исключён из Git и контекста сборки.

MQTT Explorer в Docker: <https://github.com/thomasnordquist/MQTT-Explorer/blob/master/DOCKER.md>.
