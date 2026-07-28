-- REVERT
BEGIN;
UPDATE organisation_relationship SET connection_type='seller_to_equipment_manufacturer', updated_at=now()
 WHERE id='b2a2f56a-181c-4390-b40b-6dc29794b708';
COMMIT;
