# Authorization System Implementation Requirements

You are building a new authorization system with the following requirements:

## Core Requirements
- Implement JWT token authorization for both API and UI components
- we are using the keycloak for authentication, so we need to make sure we will sync user profile information with the keycloak user profile
- Use PKCE flow for OAuth authentication
- Create separate user profile and organization APIs
- Keep authorization external from existing APIs to avoid collisions
- Follow the provided schema for API design
- implement the caching for faster response time and reduce load on the database

## API Specifications
- Expose user profile APIs
- Expose organization APIs
- Support future API additions
- Design APIs in a modular, separate way to prevent conflicts with existing endpoints

## Frontend Integration
- Reference the provided dummy UI repository (same folder structure)
- Ensure all APIs are compatible with the UI
- Update UI according to requirements as needed

## Authentication Flow
- Use JWT token-based authorization for both API and UI
- Implement PKCE flow for OAuth
- Provide client ID and authorization URL

## Deliverables
- Documented API schemas
- User and organization profile endpoints
- JWT token handling implementation
- Integration-ready solution for the provided UI