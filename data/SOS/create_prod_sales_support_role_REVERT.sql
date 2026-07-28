-- REVERT: remove the sales_support role created in PROD on 2026-07-28
BEGIN;
DELETE FROM role WHERE id='0bfcd3ab-5fe0-4d4c-8f03-edc7d0072699';
COMMIT;
