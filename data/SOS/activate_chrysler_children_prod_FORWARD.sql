-- Activate all Chrysler Of Forest City fleet-account/partner children (prod)  2026-07-28
-- Only 1 was inactive: Time Manufacturing Company (61c4cb9c)
BEGIN;
UPDATE organisation SET is_active=true, updated_at=now()
 WHERE id='61c4cb9c-c7c8-465b-a68d-9355178072b6' AND is_active=false;
COMMIT;
