# Architecture

This document explains the structure and design decisions of the fullstack e-commerce application.

## System Overview

The application uses a three-tier architecture with a Spring Boot backend API, Angular frontend SPA, and PostgreSQL database. Authentication uses JWT tokens, and the system supports two roles: Customer and Administrator.

**Technology stack:**
- Backend: Spring Boot 4.0.6, Java 21, Maven
- Frontend: Angular 21, TypeScript 5.9, Tailwind CSS 4
- Database: PostgreSQL 18, Flyway migrations
- Security: JWT (JJWT 0.13.0), Spring Security

## Project Structure

```
layer2-fullstack-app/
├── onlineshopapi/          # Spring Boot REST API
├── onlineshopui/           # Angular SPA
├── docker/                 # Docker Compose for local database
└── docs/                   # Documentation
```

## Backend Architecture

### Directory Structure

```
onlineshopapi/src/main/java/msg/onlineshopapi/
├── config/                 # Application configuration
│   └── OpenApiConfig.java  # Swagger/OpenAPI setup
├── controller/             # REST API endpoints
│   ├── AuthController.java
│   ├── ProductController.java
│   ├── ProductCategoryController.java
│   └── OrderController.java
├── dto/                    # Data Transfer Objects
│   └── mapper/             # Entity-DTO converters
├── exception/              # Custom exceptions
│   └── GlobalExceptionHandler.java
├── model/                  # JPA entities
├── repository/             # Spring Data JPA repositories
├── security/               # Security configuration
│   ├── SecurityConfig.java
│   ├── JwtService.java
│   ├── JwtProperties.java
│   ├── JwtAuthFilter.java
│   └── UserDetailsServiceImpl.java
└── service/                # Business logic
    └── strategy/           # Order processing strategies
        ├── OrderStrategy.java
        ├── SingleLocationStrategy.java
        ├── MostAbundantStrategy.java
        └── OrderStrategyConfig.java
```

### Design Patterns

**Layered Architecture:**
- **Controller Layer** - Handles HTTP requests/responses, validates input
- **Service Layer** - Contains business logic, orchestrates operations
- **Repository Layer** - Data access via Spring Data JPA
- **DTO Layer** - Decouples internal models from API contracts

**Strategy Pattern:**
Order processing supports multiple fulfillment strategies selected at runtime:
- `SINGLE_LOCATION` - Ship entire order from one warehouse
- `MULTIPLE_LOCATIONS` - Split order across warehouses (most abundant stock)

Configuration in `application.yml`:
```yaml
order:
  strategy: SINGLE_LOCATION
```

**Global Exception Handling:**
`@RestControllerAdvice` catches exceptions and returns consistent error responses.

### Security Architecture

**JWT Authentication Flow:**
1. User authenticates via `/api/auth/login`
2. Backend validates credentials against database
3. `JwtService` generates signed JWT token with user details and roles
4. Client stores token (localStorage)
5. Client sends token in `Authorization: Bearer {token}` header
6. `JwtAuthFilter` intercepts requests, validates token, sets `SecurityContext`

**Authorization:**
- Controllers use `@PreAuthorize("hasRole('ADMIN')")` for role-based access
- Password encoding via BCrypt
- CORS configured for allowed origins

### Database Schema

Flyway manages schema migrations in `src/main/resources/db/migration/`:
- `V1__create_tables.sql` - Base schema (users, products, categories, orders, stock)
- `local/V1.1__populate_mock_data.sql` - Mock data for local development

Schema: `onlineshop`

**Key entities:**
- `User` - Customer and admin accounts (role-based)
- `Product` - Product catalog with categories
- `Order` - Order header and line items
- `Stock` - Warehouse inventory by location

### API Documentation

Swagger UI available at `/api/swagger-ui.html` when running. Configuration in `OpenApiConfig.java`.

## Frontend Architecture

### Directory Structure

```
onlineshopui/src/app/
├── clib/                   # Shared component library
│   ├── components/         # Reusable UI components
│   │   ├── card/
│   │   ├── modal/
│   │   ├── navbar/
│   │   ├── notification-popup/
│   │   ├── spinner/
│   │   ├── error-message/
│   │   └── icon/
│   ├── layouts/            # Layout wrappers
│   │   └── root-layout/    # Main app layout with navbar
│   └── services/           # Shared utilities
├── core/                   # Core infrastructure
│   ├── config/
│   │   └── constants/      # Navigation routes, API endpoints
│   ├── mocks/              # MSW handlers for mock mode
│   ├── providers/          # DI providers (interceptors, guards)
│   ├── services/           # Cross-cutting services (notifications, env)
│   └── types/              # Shared types, DTOs, enums
└── features/               # Feature modules (lazy-loaded)
    ├── auth/               # Authentication
    │   ├── components/     # Login, register forms
    │   ├── guards/         # authGuard, guestGuard, rolesGuard
    │   ├── interceptors/   # AuthTokenInterceptor
    │   └── services/       # AuthService
    ├── cart/               # Shopping cart management
    ├── orders/             # Order history and creation
    └── products/           # Product catalog and admin CRUD
```

### Design Patterns

**Feature-Based Architecture:**
Each feature (auth, products, cart, orders) is a self-contained module with its own:
- Components
- Services
- Guards/interceptors
- Routing configuration

Lazy-loaded via Angular Router for optimal bundle size.

**Standalone Components:**
No `NgModules`. All components are standalone with explicit imports, improving tree-shaking and reducing boilerplate.

**Signals for State Management:**
Angular signals provide reactive state without external libraries. Used for:
- Cart state
- Authentication state
- Notification queue

**Component Library (clib):**
Reusable UI primitives (cards, modals, navbar) shared across features. Layout components provide consistent structure.

### Routing Architecture

**Route structure:**
```
/auth/login          - Login page (guestGuard)
/auth/register       - Registration (guestGuard)
/products/overview   - Product catalog (authGuard)
/products/manage     - Admin product CRUD (authGuard + rolesGuard)
/cart                - Shopping cart (authGuard)
/orders              - Order history (authGuard)
```

**Route guards:**
- `authGuard` - Requires authentication (checks JWT in localStorage)
- `guestGuard` - Blocks authenticated users (redirects to products)
- `rolesGuard` - Requires specific role (e.g., ADMIN for product management)

Guards configured in `core/providers/`.

**Lazy loading:**
Feature modules loaded on-demand:
```typescript
{
  path: 'products',
  loadChildren: () => import('./features/products/products.routes')
}
```

### HTTP Architecture

**Interceptors:**
- `AuthTokenInterceptor` - Adds `Authorization` header to all requests
- Configured in `ApplicationConfig` providers

**Services:**
Each feature has a service that calls backend API:
- `AuthService` - Login, register, token management
- `ProductService` - Product CRUD
- `CartService` - Cart operations
- `OrderService` - Order creation and history

**Environment configuration:**
- `development` - Real backend at `${API_URL}`
- `mock` - MSW intercepts requests, returns mock data
- `production` - Production backend

File replacements in `angular.json` swap environment files per configuration.

### Mock Service Worker (MSW)

**Purpose:** Enable frontend development without running backend.

**Setup:**
- Handlers in `core/mocks/handlers/`
- Activated in mock environment (`npm run start:mock`)
- Intercepts HTTP requests, returns mock responses

**Use cases:**
- Frontend development without backend
- E2E testing with controlled data
- Demos without infrastructure

### Styling Architecture

**Tailwind CSS 4:**
Utility-first CSS framework. Configuration in `tailwind.config.js`.

**Theming:**
CSS variables for colors, spacing. Light mode only (dark mode not implemented).

**Component styles:**
Components use inline Tailwind classes. No component-specific CSS files.

## Cross-Cutting Concerns

### Error Handling

**Backend:**
- `GlobalExceptionHandler` catches exceptions
- Returns standardized error DTOs with HTTP status codes
- Validation errors return 400 with field-level details

**Frontend:**
- HTTP interceptors catch errors
- `NotificationService` displays error messages
- User-friendly messages replace technical errors

### Logging

**Backend:**
- SLF4J with Logback
- Logs to console (local) or files (production)
- Configured in `logback-spring.xml`

**Frontend:**
- Console logging in development
- Disabled in production builds

### CORS Configuration

Backend allows requests from configured origins:
```yaml
cors:
  allowed-origins: http://localhost:4200
```

Configured in `SecurityConfig.java`.

### Data Validation

**Backend:**
- `@Valid` on controller methods
- Bean Validation annotations on DTOs (`@NotNull`, `@Size`, etc.)
- Custom validators for business rules

**Frontend:**
- Reactive forms with validators
- Display validation errors inline
- Prevent invalid submissions

## Development Workflow

### Local Development

1. Start database: `cd docker/development && docker-compose up -d`
2. Start backend: `cd onlineshopapi && mvn spring-boot:run -Dspring-boot.run.profiles=local`
3. Start frontend: `cd onlineshopui && npm start`

### Mock Development (Frontend Only)

```bash
cd onlineshopui && npm run start:mock
```

No backend or database required. MSW provides mock API.

### Testing Strategy

**Backend:**
- Unit tests: Service layer with mocked repositories
- Integration tests: Full Spring context with Testcontainers
- Run: `mvn test`

**Frontend:**
- Unit tests: Component and service tests with Jasmine/Karma
- E2E tests: Not yet implemented
- Run: `npm test`

### Build Process

**Backend:**
```bash
mvn clean install
```

Produces `target/onlineshopapi-0.0.1-SNAPSHOT.jar`.

**Frontend:**
```bash
npm run build
```

Produces optimized bundle in `dist/onlineshopui/`.

## Deployment Considerations

### Environment Variables

**Backend requires:**
- `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USERNAME`, `DB_PASSWORD`
- `CORS_ALLOWED_ORIGINS`
- `JWT_SECRET` (strong random value in production)

**Frontend requires:**
- `API_URL` (backend base URL)

### Database Migrations

Flyway runs automatically on backend startup. Production migrations in `db/migration/`, local-only in `db/migration/local/`.

### Security Hardening

**Production checklist:**
- Use strong `JWT_SECRET` (256+ bits)
- Enable HTTPS only
- Configure secure CORS origins
- Use environment-specific application profiles
- Rotate JWT tokens periodically
- Implement refresh tokens for long sessions

## Future Considerations

### Scalability

**Backend:**
- Stateless design enables horizontal scaling
- Add Redis for session storage if needed
- Database connection pooling configured via HikariCP

**Frontend:**
- CDN for static assets
- Service worker for offline support
- Code splitting already in place via lazy loading

### Observability

**Planned:**
- Spring Boot Actuator for health checks
- Prometheus metrics export
- Distributed tracing (OpenTelemetry)
- Centralized logging (ELK stack)

### Feature Enhancements

**Potential additions:**
- Payment gateway integration
- Email notifications
- Product reviews and ratings
- Inventory alerts for low stock
- Admin dashboard with analytics
