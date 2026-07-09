-- Stellantis (production portal).
UPDATE workspace_config
SET config = config || jsonb_build_object('platform_name', 'Stellantis Pro One')
WHERE keycloak_client_id = 'shaed-stellantis-portal';

-- Amerit.
UPDATE workspace_config
SET config = config || jsonb_build_object('platform_name', 'Amerit Fleet')
WHERE keycloak_client_id = 'pni-dashboard-amerit';

-- Pritchard family — all 5 azps share "Pritchards".
UPDATE workspace_config
SET config = config || jsonb_build_object('platform_name', 'Pritchards')
WHERE keycloak_client_id IN (
  'pni-dashboard',
  'deal-jacket-ui',
  'pritchard-sourcewell',
  'pritchards-buyer-hub',
  'pritchards-upfitter-portal'
);

-- Verify:
SELECT keycloak_client_id, config->>'platform_name' AS platform_name
FROM workspace_config
WHERE keycloak_client_id IS NOT NULL
ORDER BY keycloak_client_id;




---------------------------------------------------------------------------------


-- =============================================================
-- Per-tenant email branding — UAT / prod rollout
-- =============================================================
-- Adds to workspace_config.config JSONB (shallow merge with ||):
--   platform_name → overrides "SHAED" in email subject + body
--   from_email    → overrides SENDGRID_FROM_EMAIL env default
--
-- The || merge preserves existing keys (`branding`, `tenants`,
-- `schemaVersion`, `$schema`, etc.) — only the new keys are added
-- or replaced. Existing tenant config is untouched.
--
-- Run order: UAT → verify visually with a test invite → prod.
-- After running, restart the email-manager workers (their BrandingResolver
-- caches workspace_config for 1h) so the new values take effect immediately.
-- =============================================================


-- ── PRE-FLIGHT: confirm which azps actually exist in this environment
-- (UAT/prod may have a different set than dev; safer to look before you leap.)
SELECT keycloak_client_id,
       config->>'platform_name' AS existing_platform_name,
       config->>'from_email'    AS existing_from_email
FROM workspace_config
WHERE keycloak_client_id IN (
  'shaed-stellantis-portal',
  'pni-dashboard-amerit',
  'pni-dashboard',
  'deal-jacket-ui',
  'pritchard-sourcewell',
  'pritchards-buyer-hub',
  'pritchards-upfitter-portal'
)
ORDER BY keycloak_client_id;


-- =============================================================
-- 1. platform_name — Stellantis + Amerit + Pritchard
-- =============================================================
BEGIN;

UPDATE workspace_config
SET config = config || jsonb_build_object('platform_name', 'Stellantis Pro One')
WHERE keycloak_client_id = 'shaed-stellantis-portal';

UPDATE workspace_config
SET config = config || jsonb_build_object('platform_name', 'Amerit Fleet')
WHERE keycloak_client_id = 'pni-dashboard-amerit';

UPDATE workspace_config
SET config = config || jsonb_build_object('platform_name', 'Pritchards')
WHERE keycloak_client_id IN (
  'pni-dashboard',
  'deal-jacket-ui',
  'pritchard-sourcewell',
  'pritchards-buyer-hub',
  'pritchards-upfitter-portal'
);

COMMIT;


-- =============================================================
-- 2. from_email — Stellantis only
-- =============================================================
-- ⚠ BEFORE RUNNING: confirm `no-reply@stellantispro1.ai` is a
-- **verified sender** in the SendGrid account that this environment
-- is wired to. SendGrid silently drops mail from unverified domains
-- (the email gets accepted with a 2xx but never delivered).
--
-- Amerit / Pritchard are intentionally NOT given a from_email —
-- they continue using SENDGRID_FROM_EMAIL (the shaed.ai default).
-- =============================================================
BEGIN;

UPDATE workspace_config
SET config = config || jsonb_build_object('from_email', 'no-reply@stellantispro1.ai')
WHERE keycloak_client_id = 'shaed-stellantis-portal';

COMMIT;


-- =============================================================
-- VERIFICATION — run after both COMMITs
-- =============================================================
-- Expected result for the 4 confirmed azps (dev had only these 4 — UAT/prod
-- may show more if the other 3 Pritchard azps exist there):
--
--   shaed-stellantis-portal     | Stellantis Pro One | no-reply@stellantispro1.ai
--   pni-dashboard-amerit        | Amerit Fleet       | null
--   pni-dashboard               | Pritchards         | null
--   pritchards-upfitter-portal  | Pritchards         | null
--
-- `branding_preserved` + `tenants_preserved` must both be `true` — proves
-- the `||` merge didn't clobber existing keys.

SELECT
  keycloak_client_id,
  config->>'platform_name'           AS platform_name,
  config->>'from_email'              AS from_email,
  (config ? 'branding')              AS branding_preserved,
  (config ? 'tenants')               AS tenants_preserved,
  (config ? 'schemaVersion')         AS schema_preserved
FROM workspace_config
WHERE keycloak_client_id IS NOT NULL
  AND config ? 'platform_name'
ORDER BY keycloak_client_id;


-- =============================================================
-- ROLLBACK — only run if you need to revert
-- =============================================================
-- `config - 'key'` removes just that key, leaves the rest intact.

-- Remove platform_name from every tenant:
-- BEGIN;
-- UPDATE workspace_config
-- SET config = config - 'platform_name'
-- WHERE keycloak_client_id IN (
--   'shaed-stellantis-portal',
--   'pni-dashboard-amerit',
--   'pni-dashboard',
--   'deal-jacket-ui',
--   'pritchard-sourcewell',
--   'pritchards-buyer-hub',
--   'pritchards-upfitter-portal'
-- );
-- COMMIT;

-- Remove from_email from Stellantis (reverts to env default):
-- BEGIN;
-- UPDATE workspace_config
-- SET config = config - 'from_email'
-- WHERE keycloak_client_id = 'shaed-stellantis-portal';
-- COMMIT;