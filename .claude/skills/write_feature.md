# Skill: Write Cucumber Feature

Write a Cucumber acceptance test for an API endpoint.

## Usage
Tell Claude: "Write Cucumber feature for [feature description]"

## Steps
1. Create `.feature` file in `features/` using Gherkin (Given/When/Then)
2. Create step definitions in `features/step_definitions/`
3. Use `FactoryBot` in steps for test data
4. Use `DatabaseCleaner` strategy already configured in `env.rb`
