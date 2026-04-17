# Skill: Add Resource

Generate a full Rails API resource: model, migration, policy, serializer, controller, request spec, factory, and Cucumber feature.

## Usage
Tell Claude: "Add resource [Name] with fields: [field:type ...]"

## Steps
1. Generate migration + model
2. Create Pundit policy in `app/policies/[name]_policy.rb`
3. Create controller in `app/controllers/api/v1/[names]_controller.rb`
4. Register route under `namespace :api > namespace :v1`
5. Create factory in `spec/factories/[names].rb`
6. Create request spec in `spec/requests/api/v1/[names]_spec.rb`
7. Create Cucumber feature in `features/[names].feature`
