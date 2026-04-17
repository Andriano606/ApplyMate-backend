# ApplyMate Backend — Claude Instructions

## Project Overview
Rails 8 API for the ApplyMate job search platform. Provides RESTful endpoints consumed by the React frontend.

## Stack
- Ruby 3.4 / Rails 8.1 (API mode)
- PostgreSQL 16 (Docker)
- Pundit — authorization
- Solid Queue / Solid Cache / Solid Cable
- RSpec + FactoryBot + Shoulda Matchers (unit/request specs)
- Cucumber + DatabaseCleaner (acceptance specs)
- rack-cors for CORS

## Project Structure
```
app/
  controllers/    # API controllers, inherit ApplicationController
  policies/       # Pundit policies (one per model)
  models/
  serializers/    # if added
spec/
  models/
  requests/       # request specs (preferred over controller specs)
  policies/
  factories/
  support/
features/
  step_definitions/
  support/
```

## Key Conventions
- All controllers inherit `ApplicationController` which includes `Pundit::Authorization`
- Always call `authorize @record` in controller actions
- Use `policy_scope(Model)` in index actions
- Request specs live in `spec/requests/`, not `spec/controllers/`
- Factories in `spec/factories/`, one file per model
- Cucumber features in `features/`, step definitions in `features/step_definitions/`

## Running Tests
```bash
bundle exec rspec                  # all specs
bundle exec rspec spec/models      # model specs only
bundle exec rspec spec/requests    # request specs only
bundle exec cucumber               # acceptance tests
```

## Database
Start Docker container first: `docker compose up -d`
Then: `rails db:create db:migrate`

## Skills
See `.claude/skills/` for reusable task prompts.
See `.claude/docs/` for domain documentation.
