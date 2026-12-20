/*
# Create sandbox_settings table (single-tenant, no auth)

1. New Tables
- `sandbox_settings`: stores one row of app state so the user's slider values and favorites survive a page refresh.
  - `id` (integer, primary key): fixed singleton row, always 1.
  - `state` (jsonb, not null): all range-slider values plus favorite snapshot.
  - `updated_at` (timestamptz): last write time, updated automatically.

2. Security
- Enable RLS on `sandbox_settings`.
- Grant SELECT, INSERT, UPDATE to `anon` + `authenticated` (no sign-in screen, so anon must be able to read/write its single row).
- Policies allow anon + authenticated full CRUD on this intentionally shared singleton.
*/

CREATE TABLE IF NOT EXISTS sandbox_settings (
  id integer PRIMARY KEY DEFAULT 1,
  state jsonb NOT NULL DEFAULT '{}'::jsonb,
  updated_at timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE sandbox_settings ENABLE ROW LEVEL SECURITY;

GRANT SELECT, INSERT, UPDATE ON sandbox_settings TO anon, authenticated;

DROP POLICY IF EXISTS "anon_select_sandbox_settings" ON sandbox_settings;
CREATE POLICY "anon_select_sandbox_settings" ON sandbox_settings FOR SELECT
TO anon, authenticated USING (true);

DROP POLICY IF EXISTS "anon_insert_sandbox_settings" ON sandbox_settings;
CREATE POLICY "anon_insert_sandbox_settings" ON sandbox_settings FOR INSERT
TO anon, authenticated WITH CHECK (true);

DROP POLICY IF EXISTS "anon_update_sandbox_settings" ON sandbox_settings;
CREATE POLICY "anon_update_sandbox_settings" ON sandbox_settings FOR UPDATE
TO anon, authenticated USING (true) WITH CHECK (true);
