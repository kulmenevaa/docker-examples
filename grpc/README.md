# gRPC + grpcui

Простой Go-сервер с методом `helloworld.Greeter/SayHello`, стандартным gRPC healthcheck и reflection. Веб-интерфейс grpcui подключён к `grpc-server:50051` и получает описание методов автоматически.

Из корня репозитория:

```bash
cd grpc
cp -n .env.example .env
docker compose up -d --build --wait
```

| Сервис | Адрес |
| --- | --- |
| gRPC на хосте | `127.0.0.1:50051` |
| grpcui | <http://127.0.0.1:8090> |
| gRPC внутри Compose | `grpc-server:50051` |

Порты меняются в `.env`. Используется plaintext без TLS и авторизации; порты опубликованы на `127.0.0.1`.

## Проверка в браузере

1. Открой grpcui.
2. Выбери сервис `helloworld.Greeter`, метод `SayHello`.
3. Отметь поле `name` галочкой, введи `Docker` и нажми **Invoke**.
4. В ответе должно быть `{"message":"Hello, Docker!"}`.

С пустым именем сервер ответит `Hello, World!`. Можно также вызвать `grpc.health.v1.Health/Check`: статус исправного сервера — `SERVING`.

Типы запросов и ответов взяты из официального примера gRPC Hello World; собственная реализация метода находится в `app/main.go`.

## Проверка из терминала

Команды выполняются из папки `grpc`. CLI-клиент находится в отдельном профиле `tools` и не запускается вместе с сервером:

```bash
docker compose --profile tools build grpcurl
docker compose --profile tools run --rm grpcurl -plaintext -d '{"name":"Docker"}' grpc-server:50051 helloworld.Greeter/SayHello
docker compose --profile tools run --rm grpcurl -plaintext -d '{}' grpc-server:50051 grpc.health.v1.Health/Check
```

Ожидаемые ответы: `Hello, Docker!` и `SERVING`.

```bash
docker compose ps
docker compose logs -f grpc-server grpcui
docker compose down
```

Базовые образы используют `latest`, обновления проверяются при сборке. `.env` исключён из Git и контекста сборки.

Документация: <https://github.com/fullstorydev/grpcui>, <https://github.com/grpc/grpc-go/tree/master/examples/helloworld>.
