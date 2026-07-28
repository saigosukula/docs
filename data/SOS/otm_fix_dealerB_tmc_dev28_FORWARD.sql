-- Dealer B -> Time Manufacturing Company: equipment_manufacturer -> buyer (so it's a fleet account, not a partner)  2026-07-28
BEGIN;
UPDATE organisation_relationship SET connection_type='seller_to_buyer', updated_at=now()
 WHERE id='b2a2f56a-181c-4390-b40b-6dc29794b708' AND connection_type='seller_to_equipment_manufacturer';
COMMIT;
