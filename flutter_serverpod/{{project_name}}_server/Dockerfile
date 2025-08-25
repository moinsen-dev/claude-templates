# Multi-stage Dockerfile for {{project-name}} Serverpod server

# Stage 1: Build environment
FROM dart:3.2 AS build

# Set working directory
WORKDIR /app

# Copy dependency files
COPY pubspec.yaml pubspec.lock ./

# Download dependencies
RUN dart pub get

# Copy source code
COPY . .

# Generate Serverpod code
RUN dart pub global activate serverpod_cli
RUN serverpod generate

# Compile the application
RUN dart compile exe bin/main.dart -o bin/main

# Stage 2: Runtime environment
FROM debian:bookworm-slim AS runtime

# Install runtime dependencies
RUN apt-get update && \
    apt-get install -y \
    ca-certificates \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Create app user
RUN useradd -r -s /bin/false appuser

# Set working directory
WORKDIR /app

# Copy compiled application from build stage
COPY --from=build /app/bin/main /app/main
COPY --from=build /app/config/ /app/config/
COPY --from=build /app/web/ /app/web/

# Change ownership to app user
RUN chown -R appuser:appuser /app

# Switch to app user
USER appuser

# Expose ports
EXPOSE 8080 8081 8082

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
  CMD curl -f http://localhost:8080/health || exit 1

# Set environment variables
ENV SERVERPOD_MODE=production

# Start the application
CMD ["./main", "--mode", "production"]