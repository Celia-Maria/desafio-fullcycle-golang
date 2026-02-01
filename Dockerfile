FROM golang:1.22-alpine AS builder

WORKDIR /app

COPY go.mod ./
RUN go mod download

COPY main.go .


RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o app


FROM scratch

WORKDIR /

COPY --from=builder /app/app .

CMD ["./app"]
