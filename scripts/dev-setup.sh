#!/bin/bash

# ChimeShare Development Environment Setup Script
# This script starts the development environment and runs initial setup

set -e

echo "🚀 Starting ChimeShare Development Environment..."

# Create scripts directory if it doesn't exist
mkdir -p scripts

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker and try again."
    exit 1
fi

echo "📦 Starting PostgreSQL and Redis containers..."
docker-compose -f docker-compose.yml -f docker-compose.dev.yml up -d postgres redis

echo "⏳ Waiting for PostgreSQL to be ready..."
until docker-compose exec postgres pg_isready -U chimeshare -d chimeshare_dev > /dev/null 2>&1; do
    sleep 2
done

echo "⏳ Waiting for Redis to be ready..."
until docker-compose exec redis redis-cli ping > /dev/null 2>&1; do
    sleep 2
done

echo "🗄️  Running Flyway database migrations..."
./gradlew flywayMigrate

echo "✅ Development environment is ready!"
echo ""
echo "📋 Available services:"
echo "   - PostgreSQL: localhost:5432 (chimeshare_dev database)"
echo "   - Redis: localhost:6379"
echo "   - PgAdmin: http://localhost:5050 (admin@chimeshare.local / admin123)"
echo "   - Redis Commander: http://localhost:8081"
echo ""
echo "🏃 To start the Spring Boot application:"
echo "   ./gradlew bootRun"
echo ""
echo "🔍 To view logs:"
echo "   docker-compose logs -f postgres redis"
echo ""
echo "🛑 To stop the environment:"
echo "   docker-compose down"