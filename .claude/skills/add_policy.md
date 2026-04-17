# Skill: Add Pundit Policy

Create a Pundit policy for an existing model.

## Usage
Tell Claude: "Add policy for [ModelName]"

## Steps
1. Create `app/policies/[model_name]_policy.rb` inheriting `ApplicationPolicy`
2. Implement CRUD permissions based on user role
3. Implement `Scope#resolve`
4. Create `spec/policies/[model_name]_policy_spec.rb`
