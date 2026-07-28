-- FLUSH (hard delete) Stellantis -> Pritchard Companies edge  (generated 2026-07-26)
-- Edge id 67b4766f-00d4-4172-a4a7-3f5189131fb2  (connection_type=oem_to_seller)
-- Reversible via unlink_stellantis_pritchard_REVERT.sql (re-inserts the exact original row)
BEGIN;
DELETE FROM organisation_relationship WHERE id = '67b4766f-00d4-4172-a4a7-3f5189131fb2';
COMMIT;
