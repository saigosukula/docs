-- Keep Time Manufacturing Company (61c4cb9c) active; flush duplicate ...Inc (8b64c691-7a07-4045-a5c9-e29aa712b819)  2026-07-28
BEGIN;
DELETE FROM authz_audit_log WHERE org_id='8b64c691-7a07-4045-a5c9-e29aa712b819' OR target_id='8b64c691-7a07-4045-a5c9-e29aa712b819';
DELETE FROM user_org_role WHERE org_id='8b64c691-7a07-4045-a5c9-e29aa712b819' OR resource_id IN (SELECT id FROM resource WHERE org_id='8b64c691-7a07-4045-a5c9-e29aa712b819');
DELETE FROM organisation_relationship WHERE parent_org_id='8b64c691-7a07-4045-a5c9-e29aa712b819' OR child_org_id='8b64c691-7a07-4045-a5c9-e29aa712b819';
DELETE FROM resource WHERE org_id='8b64c691-7a07-4045-a5c9-e29aa712b819';
DELETE FROM workspace_config WHERE org_id='8b64c691-7a07-4045-a5c9-e29aa712b819';
DELETE FROM organisation WHERE id='8b64c691-7a07-4045-a5c9-e29aa712b819';
UPDATE organisation SET is_active=true, updated_at=now() WHERE id='61c4cb9c-c7c8-465b-a68d-9355178072b6';
COMMIT;
