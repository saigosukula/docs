-- REVERT UAT
BEGIN;
DELETE FROM organisation_relationship WHERE created_by='cfc-dualrole-upfitter-2026-07-26' AND parent_org_id='2ea8ed84-c2a7-437f-ae03-2feccfc17e9d';
COMMIT;
