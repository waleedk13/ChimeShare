#!/bin/bash

# ChimeShare Database Connectivity Test Script
# Tests PostgreSQL and Redis connections

set -e

echo "🔍 Testing ChimeShare Database Connectivity..."

# Test PostgreSQL connection
echo "📊 Testing PostgreSQL connection..."
if docker-compose exec postgres psql -U chimeshare -d chimeshare_dev -c "SELECT version();" > /dev/null 2>&1; then
    echo "✅ PostgreSQL connection successful"
    
    # Test if our tables exist
    TABLE_COUNT=$(docker-compose exec postgres psql -U chimeshare -d chimeshare_dev -t -c "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = 'public' AND table_name IN ('users', 'groups', 'expenses');" 2>/dev/null | xargs)
    
    if [ "$TABLE_COUNT" -eq "3" ]; then
        echo "✅ Database schema tables found (users, groups, expenses)"
    else
        echo "⚠️  Database schema incomplete. Expected 3 core tables, found: $TABLE_COUNT"
        echo "   Run: ./gradlew flywayMigrate"
    fi
else
    echo "❌ PostgreSQL connection failed"
fi

# Test Redis connection
echo "📊 Testing Redis connection..."
if docker-compose exec redis redis-cli ping > /dev/null 2>&1; then
    echo "✅ Redis connection successful"
    
    # Test Redis read/write
    docker-compose exec redis redis-cli set test_key "test_value" > /dev/null 2>&1
    REDIS_VALUE=$(docker-compose exec redis redis-cli get test_key 2>/dev/null | tr -d '\r')
    docker-compose exec redis redis-cli del test_key > /dev/null 2>&1
    
    if [ "$REDIS_VALUE" = "test_value" ]; then
        echo "✅ Redis read/write operations working"
    else
        echo "⚠️  Redis read/write test failed"
    fi
else
    echo "❌ Redis connection failed"
fi

# Test application health endpoint (if running)
echo "📊 Testing application health endpoint..."
if curl -f http://localhost:8080/api/v1/health > /dev/null 2>&1; then
    echo "✅ Application health endpoint responding"
    
    # Get detailed health status
    HEALTH_STATUS=$(curl -s http://localhost:8080/api/v1/health | jq -r '.status' 2>/dev/null || echo "unknown")
    echo "   Health status: $HEALTH_STATUS"
else
    echo "⚠️  Application not running or health endpoint not responding"
    echo "   Start with: ./gradlew bootRun"
fi

echo ""
echo "🏁 Connectivity test complete!"