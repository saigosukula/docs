-- REVERT: delete the PROD Chrysler org created on 2026-07-26
BEGIN;
DELETE FROM organisation_relationship WHERE id='171183b3-c2e6-4999-b2f0-d8282635738e';
DELETE FROM resource WHERE id='a6049450-c917-41e4-bcab-7df3496c47ed';
DELETE FROM workspace_config WHERE org_id='91e0c0fc-6c5f-485d-8d94-e4573d6429cc';
DELETE FROM organisation WHERE id='91e0c0fc-6c5f-485d-8d94-e4573d6429cc';
COMMIT;
