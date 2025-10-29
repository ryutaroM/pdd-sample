FROM golang:1.23-alpine

# Install development tools
RUN apk add --no-cache git make sqlite

# Set working directory
WORKDIR /app

# Copy go mod files
COPY go.mod go.sum ./

# Download dependencies
RUN go mod download

# Copy source code
COPY . .

# Keep container running for development
CMD ["tail", "-f", "/dev/null"]