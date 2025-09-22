FROM golang:1.21.0-alpine

WORKDIR /app

# Копируем файлы модулей сначала для лучшего кэширования
COPY go.mod go.sum ./
RUN go mod download

# Копируем весь исходный код
COPY . ./

# Собираем приложение
RUN go build -o main .

# Запускаем приложение
CMD ["./main"]

