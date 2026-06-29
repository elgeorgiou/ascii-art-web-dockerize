FROM golang:1.25.7 AS builder

WORKDIR /app

COPY go.mod .

# If your project includes a go.sum file, uncomment the next line:
# COPY go.sum .

RUN go mod download

COPY . .

# Build a static Linux binary for the Alpine runtime image.
RUN CGO_ENABLED=0 GOOS=linux go build -o ascii-art-web-dockerize ./cmd/main.go

FROM alpine:latest

LABEL project="ascii-art-web-dockerize"
LABEL authors="elgeorgiou,gpapadaki"
LABEL description="Dockerized Go web application for ASCII Art Web"

WORKDIR /app

COPY --from=builder /app/ascii-art-web-dockerize .

COPY --from=builder /app/banners ./banners
COPY --from=builder /app/templates ./templates
COPY --from=builder /app/static ./static

EXPOSE 8080

CMD ["./ascii-art-web-dockerize"]