# Step 1: Build stage
FROM golang:1.24.2-alpine as builder

# Install build dependencies
RUN apk add --no-cache git build-base

# Set working directory
WORKDIR /app

# Copy go.mod and go.sum for dependency caching
COPY go.mod go.sum ./
RUN go mod download

# Copy the rest of the source code
COPY . .

# Build the Go binary (static, no CGO)
RUN CGO_ENABLED=0 GOOS=linux go build -o main .

# Step 2: Runtime stage
FROM alpine:latest

# Set working directory
WORKDIR /root/

# Copy binary from builder stage
COPY --from=builder /app/main .

# Run the application
CMD ["./main"]