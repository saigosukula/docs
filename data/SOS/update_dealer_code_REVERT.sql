-- REVERT: restore dealer codes to their pre-change state
-- new org resource -> 49901, Pritchard resource -> 44408
BEGIN;
-- 1) release 44408 from the new org's resource (back to 49901)
UPDATE resource
   SET attributes = jsonb_set(attributes, '{dealership_code}', '"49901"'::jsonb), updated_at = now()
 WHERE id = '85dedbf4-2b3d-468e-95aa-d02922a9e1b5'
   AND attributes->>'dealership_code' = '44408';
-- 2) restore 44408 on Pritchard's resource
UPDATE resource
   SET attributes = jsonb_set(attributes, '{dealership_code}', '"44408"'::jsonb), updated_at = now()
 WHERE id = '021ec752-a865-4916-b30e-258dca0a43de'
   AND NOT (attributes ? 'dealership_code');
COMMIT;
