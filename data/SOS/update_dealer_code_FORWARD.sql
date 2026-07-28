-- Update Chrysler Of Forest City dealer code to 44408  (generated 2026-07-26)
-- 44408 was held by Pritchard's location resource 021ec752; free it, then assign to the new org's resource 85dedbf4.
-- Only the dealership_code key is touched on each resource; all other attributes preserved.
-- Reversible via update_dealer_code_REVERT.sql
BEGIN;
-- 1) free 44408: remove dealership_code from Pritchard Companies' resource (keeps brands/zip/contact)
UPDATE resource
   SET attributes = attributes - 'dealership_code', updated_at = now()
 WHERE id = '021ec752-a865-4916-b30e-258dca0a43de'
   AND attributes->>'dealership_code' = '44408';
-- 2) assign 44408 to the new Chrysler Of Forest City org's resource
UPDATE resource
   SET attributes = jsonb_set(attributes, '{dealership_code}', '"44408"'::jsonb), updated_at = now()
 WHERE id = '85dedbf4-2b3d-468e-95aa-d02922a9e1b5'
   AND attributes->>'dealership_code' = '49901';
COMMIT;
