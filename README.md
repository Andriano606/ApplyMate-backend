# ApplyMate — Backend API

Rails 8 API application for the ApplyMate job search platform.

## Stack

- Ruby 3.4 / Rails 8.1 (API mode)
- PostgreSQL 16
- Pundit (authorization)
- Solid Queue / Solid Cache / Solid Cable
- RSpec + FactoryBot + Shoulda Matchers
- Cucumber + DatabaseCleaner

## Local Setup

### 1. Start PostgreSQL via Docker

```bash
docker compose up -d
```

#### Docker PostgreSQL Credentials

| Parameter | Value                   |
|-----------|-------------------------|
| Host      | `localhost`             |
| Port      | `5432`                  |
| Username  | `applymate`             |
| Password  | `applymate_secret`      |
| DB (dev)  | `applymate_development` |
| DB (test) | `applymate_test`        |

Container name: `applymate_postgres`

### 2. Environment Variables

Copy `.env.example` to `.env`:

```bash
cp .env.example .env
```

`.env` values:

```
DB_USERNAME=applymate
DB_PASSWORD=applymate_secret
DB_HOST=localhost
DB_PORT=5432
CORS_ORIGINS=http://localhost:5173
```

### 3. Install dependencies & setup DB

```bash
bundle install
rails db:create db:migrate
```

### 4. Run the server

```bash
rails server
# API available at http://localhost:3000
```

## Testing

```bash
# RSpec
bundle exec rspec

# Cucumber
bundle exec cucumber
```

## Docker Commands

```bash
docker compose up -d        # Start DB container
docker compose down         # Stop containers
docker compose down -v      # Stop + remove volumes (wipes data)
docker compose logs db      # View DB logs
```
