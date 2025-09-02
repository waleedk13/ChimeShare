# PLANNING.md - ChimeShare Technical Planning

## Product Vision

**ChimeShare** is a minimalist expense management and social payment platform that seamlessly integrates group expense tracking with multi-platform payment capabilities. The app eliminates the friction of coordinating shared expenses by providing a clean, intuitive interface for logging expenses, managing group finances, and facilitating payments through Venmo, Zelle, PayPal, and CashApp.

### Core Vision Principles
- **Simplicity First**: Every feature designed for maximum usability with minimal complexity
- **Social by Design**: Built around group dynamics and collaborative financial management  
- **Platform Agnostic**: Unified experience across all major payment platforms
- **Mobile Native**: Optimized for on-the-go expense management and payments

## System Architecture

### High-Level Architecture
```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   React Native  │    │   Spring Boot   │    │   PostgreSQL    │
│   Mobile App    │◄───┤   Backend API   │◄───┤   Database      │
│                 │    │                 │    │                 │
└─────────────────┘    └─────────────────┘    └─────────────────┘
         │                       │                       │
         │                       │              ┌─────────────────┐
         │                       │              │     Redis       │
         │                       └──────────────┤     Cache       │
         │                                      │                 │
         │                                      └─────────────────┘
         │
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Payment APIs  │    │   File Storage  │    │  Push Notifications │
│ Venmo/Zelle/PP  │    │   AWS S3/GCS    │    │  Firebase/APNs  │
│   CashApp       │    │                 │    │                 │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

### Architecture Patterns

#### Backend Architecture (Spring Boot)
- **Layered Architecture**: Controller → Service → Repository → Database
- **Domain-Driven Design**: Clear separation of business logic by domain (Users, Groups, Expenses, Payments)
- **RESTful API Design**: Standard HTTP methods with consistent response formats
- **Event-Driven**: Asynchronous processing for payments and notifications

#### Frontend Architecture (React Native)
- **Component-Based Architecture**: Reusable UI components with clear separation of concerns
- **State Management**: Redux Toolkit for global state, React Query for server state
- **Navigation**: React Navigation with tab and stack navigators
- **Feature-Based Structure**: Organized by features rather than file types

## Technology Stack

### Frontend (Mobile)
```yaml
Core Framework:
  - React Native 0.72+
  - TypeScript 5.0+
  
State Management:
  - Redux Toolkit (global state)
  - React Query/TanStack Query (server state)
  - AsyncStorage (local persistence)
  
Navigation:
  - React Navigation 6+
  - Tab Navigator (bottom tabs)
  - Stack Navigator (screen transitions)
  
UI/UX:
  - React Native Paper (Material Design components)
  - React Native Vector Icons
  - React Native Reanimated 3 (animations)
  - React Native Gesture Handler
  
Camera/Media:
  - React Native Image Picker
  - React Native Vision Camera
  - React Native MLKIT OCR
  
Networking:
  - Axios (HTTP client)
  - React Native Network Info
  
Push Notifications:
  - React Native Firebase
  - @react-native-async-storage/async-storage
  
Development Tools:
  - Expo Dev Tools (development workflow)
  - Flipper (debugging)
  - ESLint + Prettier (code quality)
```

### Backend (API)
```yaml
Core Framework:
  - Spring Boot 3.1+
  - Java 17+
  - Spring Security 6+
  
Data Layer:
  - Spring Data JPA
  - PostgreSQL 15+
  - Redis 7+ (caching & sessions)
  - Flyway (database migrations)
  
Web Layer:
  - Spring Web MVC
  - Spring WebFlux (async operations)
  - Jackson (JSON serialization)
  - OpenAPI 3 + Swagger UI
  
Security:
  - JWT Authentication
  - OAuth2 (payment provider auth)
  - Spring Security
  - BCrypt (password hashing)
  
External Integrations:
  - Spring Boot Actuator (monitoring)
  - Spring Cloud OpenFeign (external API calls)
  - AWS SDK / Google Cloud SDK
  
Testing:
  - JUnit 5
  - Mockito
  - Testcontainers
  - Spring Boot Test
  
  Build & Deployment:
  - Gradle 8.0+ (with Kotlin DSL)
  - Docker & Docker Compose
  - GitHub Actions (CI/CD)
```

### Infrastructure & DevOps
```yaml
Cloud Platform:
  - AWS / Google Cloud Platform
  
Containerization:
  - Docker
  - Docker Compose (local development)
  
Database:
  - PostgreSQL (primary database)
  - Redis (caching, session storage)
  
File Storage:
  - AWS S3 / Google Cloud Storage (receipts, avatars)
  
Monitoring & Logging:
  - Spring Boot Actuator
  - Micrometer + Prometheus
  - ELK Stack (Elasticsearch, Logstash, Kibana)
  
CI/CD:
  - GitHub Actions
  - Docker Hub / AWS ECR (container registry)
  - AWS ECS / Google Cloud Run (deployment)
```

## Required Development Tools

### Development Environment Setup

#### Backend Development
```bash
# Required Software
- Java 17+ (OpenJDK or Oracle JDK)
- Gradle 8.0+
- Docker & Docker Compose
- PostgreSQL 15+ (local development)
- Redis 7+ (local development)
- IntelliJ IDEA or VS Code with Java extensions

# Recommended IDE Extensions
- Spring Boot Tools
- Java Extension Pack
- Docker
- Database Client (DBeaver or similar)
```

#### Frontend Development  
```bash
# Required Software
- Node.js 18+ LTS
- npm or yarn
- React Native CLI
- Android Studio (Android development)
- Xcode (iOS development - macOS only)
- VS Code or WebStorm

# Required Mobile Development Setup
- Android SDK 33+
- iOS 16+ SDK (macOS only)
- Java 11+ (for Android builds)
- Watchman (macOS/Linux)

# Recommended VS Code Extensions
- ES7+ React/Redux/React-Native snippets
- React Native Tools
- TypeScript Importer
- ESLint
- Prettier
```

#### DevOps & Deployment Tools
```bash
# Container & Cloud Tools
- Docker Desktop
- AWS CLI / Google Cloud SDK
- kubectl (Kubernetes CLI)
- Terraform (infrastructure as code)

# Monitoring & Testing Tools
- Postman or Insomnia (API testing)
- curl (command-line API testing)
- Artillery or JMeter (load testing)
```

## Database Design

### Core Tables Structure
```sql
-- Users
users (id, email, phone, name, avatar_url, created_at, updated_at)
user_payment_methods (id, user_id, platform, platform_user_id, is_default)

-- Groups & Membership
groups (id, name, description, type, created_by, created_at, updated_at)
group_members (id, group_id, user_id, role, joined_at)

-- Expenses & Transactions
expenses (id, group_id, amount, currency, description, category, paid_by, receipt_url, created_at)
expense_splits (id, expense_id, user_id, amount_owed, paid_amount, settled_at)

-- Payments
payments (id, from_user_id, to_user_id, amount, currency, platform, external_payment_id, status, group_id, expense_id, created_at)
payment_requests (id, from_user_id, to_user_id, amount, currency, description, status, group_id, created_at)
```

### Caching Strategy
```yaml
Redis Cache Keys:
  - "user:{userId}:profile" (TTL: 1 hour)
  - "group:{groupId}:members" (TTL: 30 minutes)  
  - "user:{userId}:groups" (TTL: 15 minutes)
  - "group:{groupId}:balances" (TTL: 5 minutes)
  - "expenses:recent:{userId}" (TTL: 10 minutes)
```

## External API Integrations

### Payment Platform APIs
```yaml
Priority 1 (MVP):
  - Venmo API (if available) or Venmo deep linking
  - PayPal REST API
  
Priority 2:
  - Zelle (bank partnership required)
  - CashApp API (if available) or deep linking
  
Fallback Strategy:
  - Deep linking to payment apps with pre-filled amounts
  - In-app payment tracking via user confirmation
```

### Additional Services
```yaml
Required Integrations:
  - Firebase Cloud Messaging (push notifications)
  - Apple Push Notification Service (iOS notifications)
  - Google ML Kit OCR (receipt scanning)
  - AWS S3/Google Cloud Storage (file uploads)
  
Optional Integrations:
  - Plaid (bank account verification)
  - Stripe (in-app payments if needed)
  - Twilio (SMS notifications)
```

## Security Requirements

### Authentication & Authorization
- JWT-based authentication with refresh tokens
- OAuth2 integration for payment provider authorization
- Role-based access control for group permissions
- Multi-factor authentication (optional)

### Data Protection
- All sensitive data encrypted at rest (AES-256)
- TLS 1.3 for all API communications
- PCI DSS compliance considerations (no card data storage)
- GDPR compliance for user data handling

### Security Headers & Practices
- CORS configuration for API endpoints
- Rate limiting on all public endpoints
- Input validation and sanitization
- SQL injection protection via parameterized queries
- XSS protection in all user inputs

## Development Workflow

### Git Workflow
```yaml
Branch Strategy:
  - main (production-ready code)
  - develop (integration branch)
  - feature/* (new features)
  - hotfix/* (production fixes)
  - release/* (release preparation)

Commit Convention:
  - feat: new features
  - fix: bug fixes
  - docs: documentation updates
  - refactor: code refactoring
  - test: test updates
```

### CI/CD Pipeline
```yaml
GitHub Actions Workflow:
  1. Code Quality Checks:
     - ESLint (frontend)
     - SonarQube (backend)
     - Security scanning
  
  2. Testing:
     - Unit tests (Jest, JUnit)
     - Integration tests
     - E2E tests (Detox for React Native)
  
  3. Build & Deploy:
     - Docker image building
     - Container registry push
     - Automated deployment to staging
     - Manual promotion to production
```

### Testing Strategy
```yaml
Backend Testing:
  - Unit tests: 80%+ coverage
  - Integration tests: All API endpoints
  - Contract tests: External API integrations
  - Load testing: Payment processing flows

Frontend Testing:
  - Unit tests: Component logic
  - Integration tests: Navigation flows
  - E2E tests: Critical user journeys
  - Visual regression tests: UI consistency
```

## Performance & Scalability

### Performance Targets
- App launch time: < 3 seconds (cold start)
- API response time: < 200ms (95th percentile)
- Payment processing: < 5 seconds end-to-end
- Offline functionality: View cached data when disconnected

### Scalability Considerations
- Horizontal scaling via container orchestration
- Database read replicas for query performance
- CDN for static assets and receipt images
- API rate limiting and caching strategies
- Background job processing for async operations

## Deployment Strategy

### Environment Setup
```yaml
Local Development:
  - Docker Compose with PostgreSQL + Redis
  - React Native development server
  - Mock payment API responses

Staging:
  - AWS ECS or Google Cloud Run
  - Managed PostgreSQL + Redis
  - Sandbox payment API endpoints

Production:
  - Auto-scaling container instances
  - Multi-AZ database deployment
  - Production payment API endpoints
  - CDN and load balancing
```

### Release Process
1. Feature development in feature branches
2. Code review and automated testing
3. Merge to develop branch
4. Deploy to staging environment
5. QA testing and stakeholder approval
6. Release branch creation and production deployment
7. Post-deployment monitoring and rollback plan

---

*This planning document serves as the technical foundation for ChimeShare development and should be updated as architectural decisions evolve.*