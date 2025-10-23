# Build stage
FROM golang:1.25.3-windowsservercore-ltsc2025 AS builder

WORKDIR /app

# Copy go mod files
COPY go.mod ./

# Download dependencies
RUN go mod download

# Copy source code
COPY . .

# Build the application
RUN go build -o myapp.exe main.go

# Runtime stage - use smaller nanoserver image
FROM mcr.microsoft.com/windows/nanoserver:ltsc2025

WORKDIR /app

# Copy the binary from builder
COPY --from=builder /app/myapp.exe .

# Expose port 8080
EXPOSE 8080

# Run the application
CMD ["myapp.exe"]