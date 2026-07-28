-- Flush all Time Manufacturing relationships except Chrysler->TMC  2026-07-28
BEGIN;
DELETE FROM organisation_relationship
 WHERE (parent_org_id='61c4cb9c-c7c8-465b-a68d-9355178072b6' OR child_org_id='61c4cb9c-c7c8-465b-a68d-9355178072b6') AND deleted_at IS NULL
   AND NOT (parent_org_id='4223ac76-d8c0-4026-92e9-8bf78fd39e8d' AND child_org_id='61c4cb9c-c7c8-465b-a68d-9355178072b6');
COMMIT;
