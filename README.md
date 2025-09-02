# ChimeShare Backend

A minimalist expense management and social payment platform backend built with Spring Boot.

## Technology Stack

- **Framework**: Spring Boot 3.1+
- **Language**: Java 17
- **Build Tool**: Gradle 8.0+ with Kotlin DSL
- **Database**: PostgreSQL 15+
- **Caching**: Redis 7+
- **Security**: Spring Security with JWT

## Prerequisites

- Java 17+
- Docker & Docker Compose (for local development)
- PostgreSQL 15+
- Redis 7+

## Getting Started

### 1. Clone the repository
```bash
git clone <repository-url>
cd chimeshare-backend
```

### 2. Set up local development environment

#### Quick Setup (Recommended)
```bash
# Run the development setup script
./scripts/dev-setup.sh
```

#### Manual Setup
```bash
# Start PostgreSQL and Redis using Docker Compose
docker-compose -f docker-compose.yml -f docker-compose.dev.yml up -d postgres redis

# Wait for services to be ready, then run database migrations
./gradlew flywayMigrate
```

#### Alternative: Local Installation
```bash
# If you prefer to install PostgreSQL and Redis locally:
# PostgreSQL: Create database 'chimeshare_dev' with user 'chimeshare'
# Redis: Start Redis server on default port 6379
```

### 3. Build and run the application
```bash
# Build the project
./gradlew build

# Run the application
./gradlew bootRun
```

### 4. Verify the setup
The application will start on port 8080. You can verify it's working by:

```bash
# Test database connectivity
./scripts/test-connectivity.sh

# Check health endpoints manually
curl http://localhost:8080/api/v1/health
curl http://localhost:8080/actuator/health
```

**Available Services:**
- Main API: http://localhost:8080/api/v1/
- Health check: http://localhost:8080/api/v1/health
- API documentation: http://localhost:8080/swagger-ui.html
- Actuator health: http://localhost:8080/actuator/health
- PgAdmin: http://localhost:5050 (admin@chimeshare.local / admin123)
- Redis Commander: http://localhost:8081

## API Endpoints

### Health Check
- `GET /api/v1/health` - Basic health check with database and Redis status
- `GET /api/v1/health/liveness` - Kubernetes liveness probe
- `GET /api/v1/health/readiness` - Kubernetes readiness probe

## Configuration

The application supports multiple profiles:
- `development` - Local development (default)
- `test` - Testing environment
- `production` - Production environment

Configuration is managed through `application.yml` with profile-specific overrides.

## Project Structure

```
src/
├── main/
│   ├── java/com/chimeshare/backend/
│   │   ├── config/          # Configuration classes
│   │   ├── controller/      # REST controllers
│   │   ├── dto/            # Data Transfer Objects
│   │   ├── entity/         # JPA entities
│   │   ├── exception/      # Exception handling
│   │   ├── repository/     # Data repositories
│   │   ├── service/        # Business logic
│   │   ├── util/           # Utility classes
│   │   └── ChimeShareApplication.java
│   └── resources/
│       ├── application.yml
│       └── db/migration/   # Flyway migrations
└── test/
    └── java/com/chimeshare/backend/
```

## Development Scripts

The `scripts/` directory contains helpful development utilities:

- `./scripts/dev-setup.sh` - Complete development environment setup
- `./scripts/dev-reset.sh` - Reset database and restart with fresh data
- `./scripts/test-connectivity.sh` - Test database and Redis connectivity

## Development Guidelines

1. Follow Spring Boot best practices
2. Use constructor injection for dependencies
3. Write comprehensive unit tests (80%+ coverage target)
4. Use Flyway for database migrations
5. Follow RESTful API design principles

### Database Management

```bash
# Apply database migrations
./gradlew flywayMigrate

# Get migration info
./gradlew flywayInfo

# Reset database (careful - deletes all data)
./scripts/dev-reset.sh
```

## Next Steps

This completes the first task from Milestone 1. The next tasks involve:
1. Setting up PostgreSQL database connection
2. Configuring Redis for caching
3. Creating Docker Compose for local development
4. Setting up database migrations with Flyway