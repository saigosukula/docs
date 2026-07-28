-- REVERT: restore the Stellantis -> Pritchard Companies edge (exact original row, incl. attributes)
BEGIN;
INSERT INTO organisation_relationship (id,parent_org_id,child_org_id,connection_type,metadata,attributes,is_active,expires_at,created_at,created_by,updated_at,updated_by,deleted_at) VALUES ('67b4766f-00d4-4172-a4a7-3f5189131fb2','23de7054-bd36-48c1-8fb9-821ce81dc795','2a180eb1-dec1-41d6-b6fa-6fd677471b0b','oem_to_seller',NULL,'{"status": "invited", "invited_at": "2026-05-22T20:48:35.295771+00:00", "invited_by": "sai.gosukula@shaed.ai", "additional_emails": [], "primary_contact_email": "admin@pritchard.shaed.ai"}','t',NULL,'2026-05-22 20:48:35.260557+00','sai.gosukula@shaed.ai','2026-05-22 20:48:35.260557+00',NULL,NULL);
COMMIT;
