-- PROD step 4: FLUSH (hard delete) Stellantis->Pritchard edge 1170486d-fc96-4289-a71a-f651ff79e381  2026-07-26
BEGIN;
DELETE FROM organisation_relationship WHERE id='1170486d-fc96-4289-a71a-f651ff79e381';
COMMIT;
