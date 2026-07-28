-- Create sales_support role in PROD (mirrors dev shaed-onboarding-service-28-jul-2026)  2026-07-28
-- Same id/name/role_type/scope as dev. Global (org_id NULL), active.
BEGIN;
INSERT INTO role (id, name, org_id, role_type, description, is_active, created_at, updated_at, created_by)
VALUES ('0bfcd3ab-5fe0-4d4c-8f03-edc7d0072699','sales_support',NULL,'org',NULL,true,now(),now(),'sai.gosukula@shaed.ai');
COMMIT;
