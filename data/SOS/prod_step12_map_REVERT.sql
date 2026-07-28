-- REVERT PROD step 1+2
BEGIN;
DELETE FROM organisation_relationship WHERE created_by='cfc-prod-map-2026-07-26';   -- 262 edges
DELETE FROM organisation WHERE created_by='cfc-prod-fleet-backfill-2026-07-26';                 -- 8 orgs
COMMIT;
