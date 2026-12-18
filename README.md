# Сокращатель ссылок

[![CI](https://github.com/kmisha/go-from-scratch-project-278/actions/workflows/ci.yml/badge.svg)](https://github.com/kmisha/go-from-scratch-project-278/actions/workflows/ci.yml)

Учебный проект Hexlet. Сервис сокращает URL, хранит их в PostgreSQL и перенаправляет по коротким ссылкам.

## Запуск

Выполните `go run .` из корня проекта. Сервер слушает порт 8080. Маршрут `GET /ping` отвечает `pong`.

[Шаг «Запуск проекта»](https://ru.hexlet.io/projects/278/members/55385?step=2)

## Проверки

Локально выполните `go test ./...`, `golangci-lint run` и `go build ./...`. Те же проверки выполняет GitHub Actions.

[Шаг «Непрерывная интеграция»](https://ru.hexlet.io/projects/278/members/55385?step=3)

## Деплой

На Render используется Dockerfile из корня репозитория. Сервис по умолчанию слушает порт 8080. Задайте переменные окружения сервиса:

- `PORT` — порт HTTP-сервера
- `DATABASE_URL` — адрес PostgreSQL для миграций
- `SENTRY_DSN` — DSN проекта мониторинга

[Шаг «Деплой и мониторинг ошибок»](https://ru.hexlet.io/projects/278/members/55385?step=4)
