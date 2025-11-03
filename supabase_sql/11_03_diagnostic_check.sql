-- ================================================
-- DIAGNOSTIC CHECK - Run this to see current state
-- ================================================

-- 1. Check if RPC function exists
SELECT
  routine_name,
  routine_type,
  security_type
FROM information_schema.routines
WHERE routine_schema = 'public'
AND routine_name = 'create_workspace_with_owner';

-- 2. Check ALL current policies on agency_members
SELECT
  schemaname,
  tablename,
  policyname,
  permissive,
  roles,
  cmd,
  qual,
  with_check
FROM pg_policies
WHERE tablename = 'agency_members'
ORDER BY policyname;

-- 3. Check ALL current policies on agencies
SELECT
  schemaname,
  tablename,
  policyname,
  permissive,
  roles,
  cmd
FROM pg_policies
WHERE tablename = 'agencies'
ORDER BY policyname;

-- 4. Check RLS status on tables
SELECT
  schemaname,
  tablename,
  rowsecurity
FROM pg_tables
WHERE schemaname = 'public'
AND tablename IN ('agencies', 'agency_members')
ORDER BY tablename;
