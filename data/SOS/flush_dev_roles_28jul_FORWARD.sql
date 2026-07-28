-- FLUSH (hard delete) unused soft-deleted roles in shaed-onboarding-service-28-jul-2026  2026-07-28
-- Keeps: admin, sales_support. Removes: finance, finance_manager, location_admin, viewer (all already soft-deleted, 0 references).
BEGIN;
DELETE FROM role WHERE id IN (
  'a60f3da6-a27d-44a2-bfb4-9aa62efc2b38',
  'd1db8fa6-d7ca-444c-b5d5-d80e838268b3',
  '0c2cbeb0-0d6f-4024-bab7-1fd0f0a63d82',
  'a31a1546-7f4b-4195-941d-0bc2bc8c711b');
COMMIT;
