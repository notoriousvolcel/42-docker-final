FROM golang:1.26-alpine

WORKDIR /usr/src/app

COPY . .

RUN go mod download

RUN CGO_ENABLED=0 GOOS=linux go build -o /my_app

CMD ["/my_app"]