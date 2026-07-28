-- Reclassify Time Manufacturing Company as a fleet account (buyer) per OTM  prod 2026-07-28
BEGIN;
UPDATE organisation SET types='{buyer}', updated_at=now()
 WHERE id='61c4cb9c-c7c8-465b-a68d-9355178072b6' AND types::text='{equipment_manufacturer}';
COMMIT;
