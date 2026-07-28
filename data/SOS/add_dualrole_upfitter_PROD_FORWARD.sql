-- PROD: add seller_to_upfitter edges for dual-role {buyer,upfitter} orgs (keeps seller_to_buyer)  2026-07-26
BEGIN;
INSERT INTO organisation_relationship (id,parent_org_id,child_org_id,connection_type,is_active,attributes,created_by,created_at,updated_at)
SELECT gen_random_uuid(), '4223ac76-d8c0-4026-92e9-8bf78fd39e8d', c.id, 'seller_to_upfitter', true, '{}'::jsonb, 'cfc-dualrole-upfitter-2026-07-26', now(), now()
FROM organisation c
WHERE c.id IN (
  SELECT r.child_org_id FROM organisation_relationship r JOIN organisation ch ON ch.id=r.child_org_id
  WHERE r.parent_org_id='4223ac76-d8c0-4026-92e9-8bf78fd39e8d' AND r.deleted_at IS NULL AND r.connection_type='seller_to_buyer'
    AND ch.types::text ~ 'upfitter' AND ch.types::text ~ 'buyer')
  AND NOT EXISTS (SELECT 1 FROM organisation_relationship x WHERE x.parent_org_id='4223ac76-d8c0-4026-92e9-8bf78fd39e8d' AND x.child_org_id=c.id AND x.connection_type='seller_to_upfitter' AND x.deleted_at IS NULL);
COMMIT;
