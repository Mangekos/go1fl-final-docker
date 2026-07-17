FROM golang:1.26-alpine 
# Я думаю для такого проекта подойдет alpine, + он легкий
WORKDIR /app

COPY . .

RUN go mod download
# Правильнее будет собирать в папку /bin, а не в корень проекта
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o app/bin/main .

CMD ["app/bin/main"]
