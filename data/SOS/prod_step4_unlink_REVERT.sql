-- REVERT PROD step 4: restore Stellantis->Pritchard edge
BEGIN;
INSERT INTO organisation_relationship (id,parent_org_id,child_org_id,connection_type,metadata,attributes,is_active,expires_at,created_at,created_by,updated_at,updated_by,deleted_at) VALUES ('1170486d-fc96-4289-a71a-f651ff79e381','58948c95-058f-4c09-ac4c-31ee39f4078e','8d3137fc-8793-4516-bc36-e663061b9fb1','oem_to_seller',NULL,'{"status": "invited", "invited_at": "2026-05-23T05:06:38.239686+00:00", "invited_by": "sai.gosukula@shaed.ai", "additional_emails": [], "primary_contact_email": "sai.gosukula@shaed.ai"}','t',NULL,'2026-05-23 05:06:38.202936+00','sai.gosukula@shaed.ai','2026-05-23 05:06:38.202936+00',NULL,NULL);
COMMIT;
