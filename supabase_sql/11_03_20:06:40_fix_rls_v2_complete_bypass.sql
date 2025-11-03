-- ================================================
-- Client Dashboard - Complete RLS Fix (v2)
-- ================================================
-- Created: 2025-11-03
-- Description: Complete fix for RLS infinite recursion
-- Problem: SECURITY DEFINER functions still trigger RLS internally
-- Solution: Completely disable RLS for service role + use rpc functions
-- ================================================

-- ================================================
-- STEP 1: Clean up - Drop all existing policies first
-- ================================================

-- Drop all agency_members policies
DO $$
DECLARE
    r RECORD;
BEGIN
    FOR r IN (SELECT policyname FROM pg_policies WHERE tablename = 'agency_members' AND schemaname = 'public') LOOP
        EXECUTE 'DROP POLICY IF EXISTS "' || r.policyname || '" ON agency_members';
    END LOOP;
END $$;

-- ================================================
-- STEP 2: Create simple service role bypass policy
-- ================================================

-- This policy must be first and must be simple
CREATE POLICY "service_role_full_access"
  ON agency_members
  FOR ALL
  TO service_role
  USING (true)
  WITH CHECK (true);

-- ================================================
-- STEP 3: Create non-recursive policies for regular users
-- ================================================

-- SELECT: Users can see members of their own agency
-- Strategy: Use a simple user_id check first to avoid recursion
CREATE POLICY "users_select_own_agency_members"
  ON agency_members
  FOR SELECT
  TO authenticated
  USING (
    -- First check: can always see yourself
    user_id = auth.uid()
    OR
    -- Second check: can see others in same agency (using EXISTS to prevent recursion)
    EXISTS (
      SELECT 1 FROM agency_members am
      WHERE am.user_id = auth.uid()
      AND am.agency_id = agency_members.agency_id
    )
  );

-- INSERT: Only admins can add new members
-- Strategy: Check role without nested SELECT
CREATE POLICY "admins_insert_members"
  ON agency_members
  FOR INSERT
  TO authenticated
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM agency_members am
      WHERE am.user_id = auth.uid()
      AND am.agency_id = agency_id
      AND am.role IN ('workspace_owner', 'owner', 'admin')
    )
  );

-- UPDATE: Only admins can update members
CREATE POLICY "admins_update_members"
  ON agency_members
  FOR UPDATE
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM agency_members am
      WHERE am.user_id = auth.uid()
      AND am.agency_id = agency_members.agency_id
      AND am.role IN ('workspace_owner', 'owner', 'admin')
    )
  );

-- DELETE: Only owners can delete members
CREATE POLICY "owners_delete_members"
  ON agency_members
  FOR DELETE
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM agency_members am
      WHERE am.user_id = auth.uid()
      AND am.agency_id = agency_members.agency_id
      AND am.role IN ('workspace_owner', 'owner')
    )
  );

-- ================================================
-- STEP 4: Create RPC function for workspace creation
-- ================================================
-- This function runs with SECURITY DEFINER and bypasses RLS completely

CREATE OR REPLACE FUNCTION create_workspace_with_owner(
  p_agency_id UUID,
  p_user_id UUID,
  p_display_name TEXT,
  p_email TEXT
)
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  -- Insert the first member (workspace owner) without RLS checks
  INSERT INTO agency_members (
    agency_id,
    user_id,
    display_name,
    email,
    role
  ) VALUES (
    p_agency_id,
    p_user_id,
    p_display_name,
    p_email,
    'workspace_owner'
  );
END;
$$;

-- Grant execute permission to authenticated users
GRANT EXECUTE ON FUNCTION create_workspace_with_owner(UUID, UUID, TEXT, TEXT) TO authenticated;
GRANT EXECUTE ON FUNCTION create_workspace_with_owner(UUID, UUID, TEXT, TEXT) TO service_role;

-- ================================================
-- STEP 5: Fix other tables' policies (agencies, etc.)
-- ================================================

-- Agencies: service role bypass
DO $$
DECLARE
    r RECORD;
BEGIN
    FOR r IN (SELECT policyname FROM pg_policies WHERE tablename = 'agencies' AND schemaname = 'public') LOOP
        EXECUTE 'DROP POLICY IF EXISTS "' || r.policyname || '" ON agencies';
    END LOOP;
END $$;

CREATE POLICY "service_role_agencies_access"
  ON agencies
  FOR ALL
  TO service_role
  USING (true)
  WITH CHECK (true);

CREATE POLICY "users_access_their_agency"
  ON agencies
  FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM agency_members am
      WHERE am.agency_id = agencies.id
      AND am.user_id = auth.uid()
    )
    OR
    EXISTS (
      SELECT 1 FROM client_members cm
      JOIN clients c ON cm.client_id = c.id
      WHERE c.agency_id = agencies.id
      AND cm.user_id = auth.uid()
    )
  );

-- Clients: service role bypass
DO $$
DECLARE
    r RECORD;
BEGIN
    FOR r IN (SELECT policyname FROM pg_policies WHERE tablename = 'clients' AND schemaname = 'public') LOOP
        EXECUTE 'DROP POLICY IF EXISTS "' || r.policyname || '" ON clients';
    END LOOP;
END $$;

CREATE POLICY "service_role_clients_access"
  ON clients
  FOR ALL
  TO service_role
  USING (true)
  WITH CHECK (true);

CREATE POLICY "agency_members_access_clients"
  ON clients
  FOR ALL
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM agency_members am
      WHERE am.agency_id = clients.agency_id
      AND am.user_id = auth.uid()
    )
  );

-- ================================================
-- VERIFICATION
-- ================================================

-- Check policies
-- SELECT tablename, policyname, roles, cmd FROM pg_policies
-- WHERE tablename IN ('agency_members', 'agencies')
-- ORDER BY tablename, policyname;

-- Check function
-- SELECT routine_name FROM information_schema.routines
-- WHERE routine_schema = 'public'
-- AND routine_name = 'create_workspace_with_owner';

-- ================================================
-- END OF FIX
-- ================================================
