# Architecture Overview

## API Versioning
All endpoints under `/api/v1/`.

## Auth Flow
JWT-based authentication (to be implemented).
- `POST /api/v1/auth/login` — returns JWT
- `POST /api/v1/auth/register` — creates user + returns JWT
- All protected routes require `Authorization: Bearer <token>` header

## Authorization
Pundit policies per model. `ApplicationController` includes `Pundit::Authorization`.

## Background Jobs
SolidQueue for async processing (emails, notifications).

## Database Connections
- Primary: `applymate_development`
- Cache: separate DB via SolidCache
- Queue: separate DB via SolidQueue
- Cable: separate DB via SolidCable
