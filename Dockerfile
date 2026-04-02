FROM golang:1.22-alpine AS builder

WORKDIR /build


COPY go.mod go.sum ./
RUN go mod download

COPY . .
RUN go build -o /app .

FROM alpine:latest

COPY --from=builder /app /bin/app
EXPOSE 8080
CMD ["bin/app"]