-- CFC fleet/partner mapping — REVERT  (undo cfc_map_FORWARD.sql)
-- Safe: targets only rows tagged by this operation's markers.
BEGIN;
DELETE FROM organisation_relationship WHERE created_by='cfc-map-2026-07-26';   -- 262 edges
-- deleting the 8 orgs cascades their auto-seeded workspace_config
DELETE FROM organisation WHERE created_by='cfc-fleet-backfill-2026-07-26';                 -- 8 orgs
COMMIT;
