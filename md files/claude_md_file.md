# CLAUDE.md - ChimeShare Project Guide

## Project Overview

**ChimeShare** is a minimalist expense management and social payment app that enables users to log expenses, manage group finances, and facilitate payments across multiple platforms (Venmo, Zelle, PayPal, CashApp).

## Core Product Principles

### Design Philosophy
- **Minimalist First**: Clean, uncluttered interfaces with plenty of whitespace
- **3-Tap Rule**: Primary actions should take maximum 3 taps, secondary actions max 5 taps
- **Consistent Visual Language**: Neutral color palette with single accent color for primary actions
- **Mobile-First**: iOS 15+ and Android 10+ native apps

### Key Value Propositions
1. Unified expense tracking and group payment coordination
2. Multi-platform payment integration in a single interface
3. Smart expense splitting for various group scenarios
4. Beautiful, intuitive user experience

## Feature Architecture

### Core Features (MVP Priority)
1. **Expense Logging**
   - Quick photo receipt capture
   - AI-powered categorization
   - Multi-currency support
   - Basic analytics

2. **Group Management**
   - Create event-based and ongoing groups
   - Smart splitting (equal, custom, percentage)
   - Real-time balance tracking
   - In-app group payments/requests

3. **Payment Integration**
   - Venmo, Zelle, PayPal, CashApp APIs
   - Unified payment interface
   - Payment status tracking
   - Cross-platform transaction flexibility

4. **Social Features**
   - Group activity feeds
   - Smart payment reminders
   - Expense sharing workflows

### Technical Stack Guidance

#### Mobile Development
- **iOS**: Swift/SwiftUI or React Native
- **Android**: Kotlin/Jetpack Compose or React Native
- **State Management**: Consider Redux/MobX for complex state
- **Database**: Local: SQLite/Room/Core Data, Cloud: Firebase/Supabase

#### Integrations Required
- Payment platform APIs (Venmo, Zelle, PayPal, CashApp)
- OCR for receipt scanning (Google ML Kit, Apple Vision)
- Push notifications (Firebase Cloud Messaging, APNs)
- Camera and gallery access
- Contacts integration

#### Backend Requirements
- User authentication and management
- Group and expense data sync
- Payment transaction logging
- Real-time notifications
- Data analytics and insights

## User Experience Guidelines

### Navigation Structure
```
Bottom Tab Navigation:
├── Home (Recent expenses, quick actions)
├── Groups (Active groups, balances)
├── Payments (Transaction history, payment methods)
└── Profile (Settings, analytics)
```

### Key User Flows to Implement

#### Primary Flows (3 taps max)
1. **Quick Expense**: Camera → Auto-categorize → Save
2. **Group Payment**: Group → Member → Amount → Payment method → Send
3. **Balance Check**: Groups → Select group → View balances

#### Secondary Flows (5 taps max)
1. **Create Group**: Groups → New → Name → Add members → Create
2. **Split Expense**: Expense → Split → Choose group → Confirm splits → Save
3. **Settle Group**: Group → Settle up → Payment method → Confirm → Send

### UI/UX Patterns

#### Visual Hierarchy
- **Primary actions**: Accent color buttons, prominent placement
- **Secondary actions**: Neutral colors, smaller prominence
- **Destructive actions**: Red/warning colors, confirmation dialogs

#### Components to Build
- Expense entry form with camera integration
- Group member selector with avatar display
- Payment method picker with platform icons
- Balance display cards with clear debt/credit indicators
- Activity feed with payment status indicators

## Development Phases

### Phase 1: MVP (Core Functionality)
- [ ] User registration/authentication
- [ ] Basic expense logging with categories
- [ ] Simple group creation and member management
- [ ] In-app payment requests (no external API integration yet)
- [ ] Basic balance calculations and display

### Phase 2: Payment Integration
- [ ] Integrate first payment platform (start with most accessible API)
- [ ] Payment status tracking
- [ ] Transaction history
- [ ] Push notifications for payment events

### Phase 3: Enhanced Features
- [ ] Receipt OCR and auto-categorization
- [ ] Advanced splitting options
- [ ] Analytics and insights
- [ ] Recurring expenses
- [ ] Group chat/messaging

### Phase 4: Platform Expansion
- [ ] Additional payment platform integrations
- [ ] Multi-currency support
- [ ] Export features
- [ ] Advanced group management

## Code Quality Standards

### Architecture Patterns
- **MVVM** or **Clean Architecture** for maintainable code structure
- **Repository Pattern** for data management
- **Dependency Injection** for testable components

### Testing Requirements
- Unit tests for business logic (80%+ coverage)
- Integration tests for payment flows
- UI tests for critical user journeys
- Mock external API calls in tests

### Security Considerations
- **Never store payment credentials** locally
- Use secure token storage (Keychain/Android Keystore)
- Implement SSL pinning for API calls
- Validate all user inputs
- Encrypt sensitive data at rest

## API Design Principles

### Data Models
```typescript
User {
  id, email, name, phone, avatar, paymentMethods[]
}

Group {
  id, name, type, members[], expenses[], balances{}
}

Expense {
  id, amount, description, category, date, paidBy, splitAmong[], receipt?
}

Payment {
  id, amount, from, to, method, status, groupId?, expenseId?
}
```

### Key Endpoints to Plan
- Authentication: `/auth/login`, `/auth/register`
- Users: `/users/profile`, `/users/payment-methods`
- Groups: `/groups`, `/groups/:id/members`, `/groups/:id/expenses`
- Expenses: `/expenses`, `/expenses/:id/split`
- Payments: `/payments`, `/payments/:id/status`

## Performance Guidelines

### Optimization Priorities
1. **Fast app launch** (< 3 seconds cold start)
2. **Smooth scrolling** in expense/transaction lists
3. **Responsive camera** for receipt capture
4. **Quick payment processing** with loading states
5. **Offline capability** for viewing data

### Caching Strategy
- Cache user and group data locally
- Sync changes when online
- Store receipt images locally with cloud backup
- Cache payment method preferences

## Accessibility Requirements

- Screen reader support for all UI elements
- High contrast mode compatibility
- Large text size support
- Voice-over navigation for critical flows
- Keyboard navigation support

## Deployment & Monitoring

### Release Strategy
- Feature flags for gradual rollouts
- A/B testing for UI changes
- Staged deployment (internal → beta → production)

### Analytics to Track
- User engagement (daily/monthly active users)
- Feature adoption rates
- Payment completion rates
- Group creation and activity metrics
- App performance metrics (crash rates, load times)

## Common Pitfalls to Avoid

1. **Over-complicating the UI** - Keep it minimal and focused
2. **Ignoring edge cases** in group splitting logic
3. **Poor error handling** in payment flows
4. **Inconsistent state management** across features
5. **Neglecting offline scenarios**
6. **Security vulnerabilities** in payment integration
7. **Poor performance** with large expense lists

## External Resources

- Payment platform documentation (Venmo, Zelle, PayPal, CashApp APIs)
- Mobile design guidelines (iOS Human Interface, Material Design)
- Financial app security best practices
- OCR/ML libraries for receipt processing

---

## Session Summary - September 1, 2025

### Milestone 1 Progress: Project Foundation & Core Setup ✅ COMPLETED

#### Backend Setup (100% Complete)
- ✅ **Spring Boot Project Initialized**: Created project with Gradle 8.0 + Kotlin DSL, Java 17
- ✅ **Dependencies Configured**: Added Spring Web, Spring Data JPA, Spring Security, PostgreSQL, Redis, Flyway
- ✅ **Database Setup**: PostgreSQL 15 running in Docker container with proper user configuration
- ✅ **Redis Integration**: Redis 7 container configured for caching and sessions
- ✅ **Docker Environment**: Complete Docker Compose setup with development overrides
- ✅ **Project Structure**: Organized packages (controllers, services, repositories, entities, config)
- ✅ **Application Configuration**: Multi-environment setup (dev, test, prod) in application.yml
- ✅ **Health Monitoring**: Custom health endpoints + Spring Boot Actuator integration
- ✅ **Database Migration**: Flyway configured with comprehensive initial schema
- ✅ **Logging Framework**: SLF4J + Logback properly configured

#### Key Components Created
- **Main Application**: `ChimeShareApplication.java` with Spring Boot annotations
- **Health Controller**: Custom health checks with database and Redis connectivity
- **Configuration Classes**: Database, Redis, and Security configuration
- **Entity Models**: User entity with JPA annotations and audit fields
- **Database Schema**: Complete migration with users, groups, expenses, payments tables
- **Development Scripts**: `dev-setup.sh`, `dev-reset.sh`, `test-connectivity.sh`

#### DevOps Setup (Partially Complete)
- ✅ **Documentation**: Comprehensive README with setup instructions
- ✅ **Docker Compose**: Multi-service development environment
- ✅ **Build System**: Gradle wrapper with proper JVM configuration
- ⏳ **Remaining**: GitHub repository, CI/CD, monitoring, staging environment

#### Technical Achievements
- **Database Schema**: 7 core tables with proper relationships, indexes, and constraints
- **Authentication Ready**: Spring Security configured, JWT dependencies added
- **API Documentation**: OpenAPI/Swagger UI integrated
- **External API Ready**: OpenFeign client configured for payment platform integration
- **Testing Framework**: JUnit 5, Testcontainers, Spring Boot Test configured
- **Performance**: HikariCP connection pooling, Redis caching infrastructure

#### Challenges Resolved
1. **Docker Installation**: Successfully installed and configured Docker Desktop on macOS
2. **Gradle Build Issues**: Fixed Java version compatibility and wrapper configuration  
3. **Database Connectivity**: Resolved PostgreSQL user authentication and networking conflicts
4. **Port Conflicts**: Resolved local PostgreSQL interference with Docker container
5. **Schema Management**: Configured Hibernate + Flyway for database management

#### Current Status
- **Backend Service**: ✅ Running on http://localhost:8080/api/v1/
- **Database**: ✅ PostgreSQL accessible with `chimeshare` user
- **Cache**: ✅ Redis operational on port 6379
- **Health Endpoints**: ✅ Responding with database and cache status
- **Security**: ✅ Spring Security active with generated development password

#### Next Steps Ready
The foundation is complete for Milestone 2: Authentication & User Management
- User registration/login endpoints can be implemented
- JWT authentication integration ready
- Database schema supports user management
- React Native frontend development can begin

#### Development Environment
```bash
# Start development environment
./scripts/dev-setup.sh

# Start backend service  
./gradlew bootRun

# Test health endpoints
curl http://localhost:8080/api/v1/actuator/health

# Access services
- Main API: http://localhost:8080/api/v1/
- PostgreSQL: localhost:5432 (chimeshare_dev database)
- Redis: localhost:6379
- PgAdmin: http://localhost:5050 
- Redis Commander: http://localhost:8081
```

**Status**: Foundation fully established ✅ Ready for feature development

---

*This guide should be referenced at the start of each Claude Code session to maintain consistency with the product vision and technical requirements.*