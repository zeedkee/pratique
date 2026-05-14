# Projet Boutique — Mini E-Commerce Microservices

A microservices-based e-commerce platform built with Spring Boot, Spring Cloud, and React Native.

## Architecture

- **produits-service** (port 8091) — Products & categories management with Redis caching
- **avis-service** (port 8092) — Product reviews, uses Feign to verify products exist
- **eureka-server** (port 8761) — Service discovery
- **api-gateway** (port 8090) — Spring Cloud Gateway routing all requests
- **mobile-app** — React Native (Expo) mobile/web client
- **Docker Compose** — Orchestrates all services, databases, and Redis

## Tech Stack

- Java 21, Spring Boot 3.4.1, Spring Cloud 2024.0.0
- PostgreSQL 16 (separate database per service)
- Redis 7 (caching for produits-service)
- Netflix Eureka (service discovery)
- Spring Cloud Gateway (API routing)
- OpenFeign (inter-service communication)
- React Native with Expo (mobile app)
- Cypress (E2E tests), JUnit 5 + Mockito (unit/integration tests)

## Prerequisites

- Docker & Docker Compose
- JDK 21
- Maven 3.x
- Node.js 20.x & npm

## Quick Start

### 1. Clone and start all services

```bash
git clone <your-repo-url>
cd projet-boutique
docker compose up --build -d
```

Wait about 60 seconds for all services to start and register with Eureka.

### 2. Verify

- Eureka Dashboard: http://localhost:8761
- Products API: http://localhost:8090/api/produits
- Categories API: http://localhost:8090/api/categories
- Reviews API: http://localhost:8090/api/avis/1
- Swagger (produits): http://localhost:8091/swagger-ui.html
- Swagger (avis): http://localhost:8092/swagger-ui.html

### 3. Run the mobile app

```bash
cd mobile-app
npm install
npx expo start
```

Press `w` for web, or scan QR code with Expo Go on your phone.

**Important:** Update the API_BASE in `mobile-app/src/api.js` with your machine's IP address.

## Running Tests

### Unit + Integration tests (produits-service)

```bash
cd produits-service
mvn test
```

### E2E tests (Cypress)

Make sure Docker Compose is running, then:

```bash
cd e2e-tests
npm install
npx cypress run
```

## API Endpoints

### Products
- `GET /api/produits` — List all products
- `GET /api/produits?categorieId={id}` — Filter by category
- `GET /api/produits/{id}` — Product detail
- `POST /api/produits` — Create a product

### Categories
- `GET /api/categories` — List all categories
- `GET /api/categories/{id}` — Category detail

### Reviews
- `GET /api/avis/{produitId}` — List reviews for a product
- `POST /api/avis` — Submit a review

## Branches

- **version1** — Microservices + Eureka + Gateway + Docker Compose (Parts 1–4)
- **version2** — Adds mobile app + tests + README (Parts 5–6)

## Stopping

```bash
docker compose down       # stop containers
docker compose down -v    # stop and remove data volumes
```
