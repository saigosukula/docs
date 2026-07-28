-- REVERT PROD OTM fix
BEGIN;
UPDATE organisation_relationship SET connection_type='seller_to_equipment_manufacturer', updated_at=now() WHERE id='06ba0f8b-7fb3-4b46-9aef-043f9f284926';
INSERT INTO organisation_relationship (id,parent_org_id,child_org_id,metadata,is_active,expires_at,created_at,created_by,attributes,connection_type,updated_at,deleted_at,updated_by) VALUES ('15379a62-4428-4d49-910e-12c6f02379a8','4223ac76-d8c0-4026-92e9-8bf78fd39e8d','bccf482b-cc9b-45fe-a57f-ed12c6c7afa9',NULL,'t',NULL,'2026-07-26 14:28:54.340418+00','cfc-dualrole-upfitter-2026-07-26','{}','seller_to_upfitter','2026-07-26 14:28:54.340418+00',NULL,NULL);
COMMIT;
