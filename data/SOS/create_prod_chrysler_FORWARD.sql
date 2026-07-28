-- CREATE Chrysler Of Forest City in PROD (mirrors UAT)  generated 2026-07-26
-- org=91e0c0fc-6c5f-485d-8d94-e4573d6429cc  resource=a6049450-c917-41e4-bcab-7df3496c47ed  rel=171183b3-c2e6-4999-b2f0-d8282635738e  parent=Stellantis(58948c95-058f-4c09-ac4c-31ee39f4078e)
-- workspace_config auto-seeds via trg_auto_seed_workspace_config on org insert.
BEGIN;
INSERT INTO organisation (id,name,slug,types,plan_type,is_active,is_onboarded,org_metadata,created_by,created_at,updated_at)
VALUES ('91e0c0fc-6c5f-485d-8d94-e4573d6429cc','Chrysler Of Forest City','chrysler-of-forest-city','{seller}','free',true,true,'{"primary_contact": {"name": "Bala", "role": "admin", "email": "bala@shaed.ai", "phone": "+1 (641) 863-1442"}, "onboarding_status": "active"}'::jsonb,'sai.gosukula@shaed.ai',now(),now());
INSERT INTO resource (id,org_id,name,slug,type,address,attributes,is_active,created_by,created_at,updated_at)
VALUES ('a6049450-c917-41e4-bcab-7df3496c47ed','91e0c0fc-6c5f-485d-8d94-e4573d6429cc','Chrysler Of Forest City','chrysler-of-forest-city','location','1445 Highway 69 South, Forest City, IA 50436, US','{"zip_code": "50436", "state_code": "IA", "dealership_code": "44408", "primary_contact": {"name": "Bala", "role": "admin", "email": "bala@shaed.ai", "phone": "+1 (641) 863-1442"}}'::jsonb,true,'sai.gosukula@shaed.ai',now(),now());
INSERT INTO organisation_relationship (id,parent_org_id,child_org_id,connection_type,is_active,attributes,created_by,created_at,updated_at)
VALUES ('171183b3-c2e6-4999-b2f0-d8282635738e','58948c95-058f-4c09-ac4c-31ee39f4078e','91e0c0fc-6c5f-485d-8d94-e4573d6429cc','oem_to_seller',true,'{"status": "invited", "invited_by": "sai.gosukula@shaed.ai", "additional_emails": [], "primary_contact_email": "bala@shaed.ai"}'::jsonb,'sai.gosukula@shaed.ai',now(),now());
COMMIT;
