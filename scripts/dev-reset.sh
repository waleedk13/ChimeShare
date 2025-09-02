#!/bin/bash

# ChimeShare Development Environment Reset Script
# This script resets the development database and reapplies migrations

set -e

echo "🔄 Resetting ChimeShare Development Database..."

echo "🛑 Stopping containers..."
docker-compose down

echo "🗑️  Removing database volume..."
docker volume rm chimeshare-new1_postgres_data 2>/dev/null || true

echo "📦 Starting fresh containers..."
docker-compose -f docker-compose.yml -f docker-compose.dev.yml up -d postgres redis

echo "⏳ Waiting for PostgreSQL to be ready..."
until docker-compose exec postgres pg_isready -U chimeshare -d chimeshare_dev > /dev/null 2>&1; do
    sleep 2
done

echo "🗄️  Running Flyway database migrations..."
./gradlew flywayMigrate

echo "✅ Database reset complete!"
echo ""
echo "🏃 To start the Spring Boot application:"
echo "   ./gradlew bootRun"