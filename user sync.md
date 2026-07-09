


# User Synchronization with Keycloak

## Overview
This document describes the API endpoints and synchronization strategy for syncing user data between your system and Keycloak.

## Keycloak User Management APIs

### Create User
**POST** `/admin/realms/{realm}/users`

Creates a new user. Username must be unique.

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| realm | path | yes | Realm name (not ID) |
| UserRepresentation | body | yes | User object |

**Responses:**
- `201 Created`
- `400 Bad Request`
- `403 Forbidden`
- `409 Conflict`
- `500 Internal Server Error`

### Get User
**GET** `/admin/realms/{realm}/users/{user-id}`

Retrieves user details.

**Responses:**
- `200 OK` - User representation
- `403 Forbidden`
- `404 Not Found`

### Update User
**PUT** `/admin/realms/{realm}/users/{user-id}`

Updates user information.
**Request Body:** `UserRepresentation`

**Responses:**
- `204 No Content`
- `400 Bad Request`
- `403 Forbidden`
- `404 Not Found`
- `409 Conflict`

### Delete User
**DELETE** `/admin/realms/{realm}/users/{user-id}`

Deletes a user.

**Responses:**
- `204 No Content`
- `403 Forbidden`
- `404 Not Found`

## User Representation Schema

```json
{
    "id": "string",
    "username": "string",
    "email": "string",
    "firstName": "string",
    "lastName": "string",
    "enabled": true,
    "emailVerified": true,
    "attributes": {
        "key": ["value"]
    },
    "federatedIdentities": [
        {
            "identityProvider": "string",
            "userId": "string",
            "userName": "string"
        }
    ]
}
```

## Synchronization Strategy

Implement bidirectional sync using Keycloak event listeners:
1. **Outbound:** Hit Keycloak APIs when local user data changes
2. **Inbound:** Expose APIs to receive user updates from Keycloak listeners
3. **Event Listeners:** Configure Keycloak extensions to trigger sync on user events


How to use the Inbound Sync:
You can configure a Keycloak event listener to hit the following endpoint whenever a user event occurs: URL: http://localhost:8001/api/v2/authz/users/sync/inbound Method: POST Body: Keycloak UserRepresentation JSON
Get User to check if user exist in onboarding service: URL: curl -X GET "http://localhost:8001/api/v2/authz/users/by-email/user@example.com" \
     -H "X-Sync-Secret: <REDACTED>" Method: GET If user exists, update or delete as needed. If user does not exist, do nothing.
Here are a few tasks we want to accomplish with Keycloak extensions:
1. Create a new custom Keycloak theme for our organization (SHAED) to replace the default theme, ensuring consistent branding and user experience across authentication screens.
2. Whenever any updates happen in Keycloak, check if the affected user also exists in the What's Your Onboarding Service.
<!-- 3. Ensure that whenever a user is created in Keycloak, the user is also automatically created in the onboarding service.
This ensures that user data remains consistent across both platforms.
3. In the future, whenever a user is created or updated in Keycloak, automatically create or update the corresponding user in the onboarding service if they exist in both systems. -->
4. Only synchronize changes for users who already exist in the onboarding service; do not create onboarding users for every Keycloak user. If a user is updated or deleted in Keycloak and also exists in the onboarding service, apply the same update or deletion in the onboarding service to keep both systems consistent.
I think the fourth point would be better to only modify the user which is already there in the onboarding system, because keycloak can have a lot of users that may not be in the onboarding service. What we'll do is, whenever the user exists in the keycloak onboarding service and something is happening to that user in keycloak, like adding user attributes or changing his name or something like that, or deleting any user from there, then it should delete here also. Whenever any update happens, it should happen here also. I think that would be better. 