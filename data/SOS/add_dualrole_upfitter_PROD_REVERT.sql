-- REVERT PROD
BEGIN;
DELETE FROM organisation_relationship WHERE created_by='cfc-dualrole-upfitter-2026-07-26' AND parent_org_id='4223ac76-d8c0-4026-92e9-8bf78fd39e8d';
COMMIT;
