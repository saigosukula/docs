-- REVERT: restore flushed Time Manufacturing relationships
BEGIN;
INSERT INTO organisation_relationship (id,parent_org_id,child_org_id,metadata,is_active,expires_at,created_at,created_by,attributes,connection_type,updated_at,deleted_at,updated_by) VALUES ('b2a2f56a-181c-4390-b40b-6dc29794b708','e561b489-f935-4737-825a-7e87ae38009c','61c4cb9c-c7c8-465b-a68d-9355178072b6',NULL,'t',NULL,'2026-07-28 09:58:15.018446+00','balaji.sankar@shaed.ai','{"status": "active", "connected_at": "2026-07-28T09:58:15.026125+00:00", "connected_by": "balaji.sankar@shaed.ai", "via_dealer_id": "e561b489-f935-4737-825a-7e87ae38009c"}','seller_to_buyer','2026-07-28 15:05:58.673329+00',NULL,NULL);
COMMIT;
