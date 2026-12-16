FROM golang:latest AS build

WORKDIR /app
COPY app/ ./
RUN CGO_ENABLED=0 go build -trimpath -o /out/server .

FROM alpine:latest

COPY --from=build /out/server /usr/local/bin/server

USER 65532:65532
EXPOSE 8080
CMD ["/usr/local/bin/server"]
