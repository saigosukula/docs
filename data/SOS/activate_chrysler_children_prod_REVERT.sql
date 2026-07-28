-- REVERT: set Time Manufacturing Company back to inactive
BEGIN;
UPDATE organisation SET is_active=false, updated_at=now() WHERE id='61c4cb9c-c7c8-465b-a68d-9355178072b6';
COMMIT;
