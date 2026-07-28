-- PROD: follow OTM - move Time Manufacturing + mobility works to seller_to_buyer  2026-07-28
BEGIN;
-- mobility works: keep seller_to_buyer, drop the (OTM-invalid) seller_to_upfitter edge
DELETE FROM organisation_relationship WHERE id='15379a62-4428-4d49-910e-12c6f02379a8';
-- Time Manufacturing Company: equipment_manufacturer -> buyer
UPDATE organisation_relationship SET connection_type='seller_to_buyer', updated_at=now() WHERE id='06ba0f8b-7fb3-4b46-9aef-043f9f284926';
COMMIT;
