-- REVERT: back to equipment_manufacturer
BEGIN;
UPDATE organisation SET types='{equipment_manufacturer}', updated_at=now() WHERE id='61c4cb9c-c7c8-465b-a68d-9355178072b6';
COMMIT;
