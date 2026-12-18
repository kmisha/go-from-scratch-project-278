FROM golang:1.27-alpine AS builder
WORKDIR /src

COPY go.mod go.sum ./
RUN go mod download
RUN CGO_ENABLED=0 go build -o /build/goose github.com/pressly/goose/v3/cmd/goose

COPY . .
RUN CGO_ENABLED=0 go build -o /build/app .

FROM alpine:3.22
COPY --from=builder /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs/ca-certificates.crt
WORKDIR /app

COPY --from=builder /build/app /app/bin/app
COPY --from=builder /build/goose /usr/local/bin/goose
COPY db/migrations /app/db/migrations
COPY bin/run.sh /app/bin/run.sh

EXPOSE 8080
CMD ["/bin/sh", "/app/bin/run.sh"]
