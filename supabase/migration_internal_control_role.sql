-- ============================================================
-- Internal Control replaces Compliance in the account-opening pipeline
-- ============================================================
-- The review pipeline is now Client Service -> Internal Control ->
-- Account Opening (enforced in update-status.js). This allows the new
-- 'internal_control' role in admin_roles. 'compliance' stays a valid
-- role: Compliance keeps access to the admin site but no longer owns a
-- step, so existing Compliance assignments are left as they are.
--
-- Application statuses are unchanged; no rows in
-- account_opening_applications are touched.
--
-- Run once against the same Supabase project, after
-- migration_admin_roles.sql. Safe to re-run.

alter table admin_roles drop constraint if exists admin_roles_role_check;

alter table admin_roles
  add constraint admin_roles_role_check
  check (role in ('client_service', 'internal_control', 'account_opening', 'compliance'));
