-- FLUSH (hard delete) Chrysler of Forest City from PROD  (generated 2026-07-26)
-- org 2bafe2e8-d86d-4000-9436-96cb0ca6ddc9. User will re-create manually (same as UAT).
-- Full backup captured in _preflush_backup_prod_2bafe2e8.json before running.
BEGIN;
DELETE FROM org_brand_relationships   WHERE code_owner_org_uuid='2bafe2e8-d86d-4000-9436-96cb0ca6ddc9' OR brand_org_uuid='2bafe2e8-d86d-4000-9436-96cb0ca6ddc9' OR channel_org_uuid='2bafe2e8-d86d-4000-9436-96cb0ca6ddc9';
DELETE FROM org_oem_code              WHERE org_id='2bafe2e8-d86d-4000-9436-96cb0ca6ddc9';
DELETE FROM organisation_relationship WHERE parent_org_id='2bafe2e8-d86d-4000-9436-96cb0ca6ddc9' OR child_org_id='2bafe2e8-d86d-4000-9436-96cb0ca6ddc9';
DELETE FROM workspace_config          WHERE org_id='2bafe2e8-d86d-4000-9436-96cb0ca6ddc9';
DELETE FROM organisation              WHERE id='2bafe2e8-d86d-4000-9436-96cb0ca6ddc9';
COMMIT;
