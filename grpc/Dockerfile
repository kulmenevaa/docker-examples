FROM golang:latest AS build

WORKDIR /app
COPY app/go.mod app/go.sum ./
RUN go mod download
COPY app/ ./
RUN CGO_ENABLED=0 go build -trimpath -o /out/server .

FROM alpine:latest AS grpc-server

COPY --from=build /out/server /usr/local/bin/server

USER 65532:65532
EXPOSE 50051
CMD ["/usr/local/bin/server"]

FROM fullstorydev/grpcui:latest AS grpcui-binary

FROM alpine:latest AS grpcui

COPY --from=grpcui-binary /bin/grpcui /usr/local/bin/grpcui
COPY --from=grpcui-binary /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs/ca-certificates.crt

USER 65532:65532
EXPOSE 8080
ENTRYPOINT ["/usr/local/bin/grpcui", "-bind=0.0.0.0", "-port=8080", "-open-browser=false"]

FROM fullstorydev/grpcurl:latest AS grpcurl
