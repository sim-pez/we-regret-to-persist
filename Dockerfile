FROM golang:1.27-alpine AS builder

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY . .
RUN CGO_ENABLED=0 go build -o /status ./cmd/status

FROM alpine:3.24

COPY --from=builder /status /status

ENTRYPOINT ["/status"]
