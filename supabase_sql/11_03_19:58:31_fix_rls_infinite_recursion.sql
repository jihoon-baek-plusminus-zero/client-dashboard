-- ================================================
-- Client Dashboard - Fix RLS Infinite Recursion
-- ================================================
-- Created: 2025-11-03
-- Description: Fix infinite recursion in agency_members RLS policies
-- Issue: INSERT and SELECT policies were creating circular references
-- Solution: Add service role bypass + SECURITY DEFINER helper functions
-- ================================================

-- ================================================
-- STEP 1: Add Service Role Bypass Policies
-- ================================================
-- Service role (admin client) should be able to bypass all RLS checks
-- This is critical for workspace creation where no members exist yet

CREATE POLICY "Service role bypass for all operations"
  ON agency_members FOR ALL
  USING (
    (current_setting('request.jwt.claims', true)::json->>'role')::text = 'service_role'
  )
  WITH CHECK (
    (current_setting('request.jwt.claims', true)::json->>'role')::text = 'service_role'
  );

-- ================================================
-- STEP 2: Create Helper Functions with SECURITY DEFINER
-- ================================================
-- These functions run with elevated privileges and bypass RLS
-- This prevents infinite recursion in policy checks

-- Function: Get user's agency_id without triggering RLS
CREATE OR REPLACE FUNCTION get_user_agency_id()
RETURNS UUID AS $$
DECLARE
  result UUID;
BEGIN
  SELECT agency_id INTO result
  FROM agency_members
  WHERE user_id = auth.uid()
  LIMIT 1;

  RETURN result;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER STABLE;

-- Function: Check if user is admin of a specific agency
CREATE OR REPLACE FUNCTION is_agency_admin(check_agency_id UUID)
RETURNS BOOLEAN AS $$
BEGIN
  RETURN EXISTS (
    SELECT 1 FROM agency_members
    WHERE agency_id = check_agency_id
    AND user_id = auth.uid()
    AND role IN ('workspace_owner', 'owner', 'admin')
  );
END;
$$ LANGUAGE plpgsql SECURITY DEFINER STABLE;

-- Function: Check if user is workspace owner
CREATE OR REPLACE FUNCTION is_workspace_owner(check_agency_id UUID)
RETURNS BOOLEAN AS $$
BEGIN
  RETURN EXISTS (
    SELECT 1 FROM agency_members
    WHERE agency_id = check_agency_id
    AND user_id = auth.uid()
    AND role IN ('workspace_owner', 'owner')
  );
END;
$$ LANGUAGE plpgsql SECURITY DEFINER STABLE;

-- Function: Check if user is member of agency
CREATE OR REPLACE FUNCTION is_agency_member(check_agency_id UUID)
RETURNS BOOLEAN AS $$
BEGIN
  RETURN EXISTS (
    SELECT 1 FROM agency_members
    WHERE agency_id = check_agency_id
    AND user_id = auth.uid()
  );
END;
$$ LANGUAGE plpgsql SECURITY DEFINER STABLE;

-- ================================================
-- STEP 3: Drop and Recreate Existing Policies
-- ================================================

-- Drop existing problematic policies
DROP POLICY IF EXISTS "Members can view same agency members" ON agency_members;
DROP POLICY IF EXISTS "Admins can insert members" ON agency_members;
DROP POLICY IF EXISTS "Admins can update members" ON agency_members;
DROP POLICY IF EXISTS "Owners can delete members" ON agency_members;

-- Recreate SELECT policy with helper function (no recursion)
CREATE POLICY "Members can view same agency members"
  ON agency_members FOR SELECT
  USING (
    is_agency_member(agency_id)
  );

-- Recreate INSERT policy with helper function (no recursion)
CREATE POLICY "Admins can insert members"
  ON agency_members FOR INSERT
  WITH CHECK (
    is_agency_admin(agency_id)
  );

-- Recreate UPDATE policy with helper function (no recursion)
CREATE POLICY "Admins can update members"
  ON agency_members FOR UPDATE
  USING (
    is_agency_admin(agency_id)
  );

-- Recreate DELETE policy with helper function (no recursion)
CREATE POLICY "Owners can delete members"
  ON agency_members FOR DELETE
  USING (
    is_workspace_owner(agency_id)
  );

-- ================================================
-- STEP 4: Update Other Tables' Policies to Use Helper Functions
-- ================================================

-- Update agencies policy to use helper function
DROP POLICY IF EXISTS "Users can access their agency" ON agencies;
CREATE POLICY "Users can access their agency"
  ON agencies FOR ALL
  USING (
    is_agency_member(id)
    OR
    id IN (
      SELECT c.agency_id
      FROM client_members cm
      JOIN clients c ON cm.client_id = c.id
      WHERE cm.user_id = auth.uid()
    )
  );

-- Update clients policy to use helper function
DROP POLICY IF EXISTS "Agency members can access their clients" ON clients;
CREATE POLICY "Agency members can access their clients"
  ON clients FOR ALL
  USING (
    is_agency_member(agency_id)
  );

-- Update member_groups policy
DROP POLICY IF EXISTS "Agency members can access their groups" ON member_groups;
CREATE POLICY "Agency members can access their groups"
  ON member_groups FOR ALL
  USING (
    is_agency_member(agency_id)
  );

-- Update projects SELECT policy
DROP POLICY IF EXISTS "Agency members can access their projects" ON projects;
CREATE POLICY "Agency members can access their projects"
  ON projects FOR SELECT
  USING (
    is_agency_member(agency_id)
  );

-- Update projects INSERT policy
DROP POLICY IF EXISTS "Managers can create projects" ON projects;
CREATE POLICY "Managers can create projects"
  ON projects FOR INSERT
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM agency_members
      WHERE agency_id = projects.agency_id
      AND user_id = auth.uid()
      AND role IN ('workspace_owner', 'owner', 'admin', 'manager')
    )
  );

-- Update projects UPDATE policy
DROP POLICY IF EXISTS "Managers can update projects" ON projects;
CREATE POLICY "Managers can update projects"
  ON projects FOR UPDATE
  USING (
    EXISTS (
      SELECT 1 FROM agency_members
      WHERE agency_id = projects.agency_id
      AND user_id = auth.uid()
      AND role IN ('workspace_owner', 'owner', 'admin', 'manager')
    )
  );

-- Update projects DELETE policy
DROP POLICY IF EXISTS "Admins can delete projects" ON projects;
CREATE POLICY "Admins can delete projects"
  ON projects FOR DELETE
  USING (
    is_agency_admin(agency_id)
  );

-- Update pages policies
DROP POLICY IF EXISTS "Workspace owners can access all pages" ON pages;
CREATE POLICY "Workspace owners can access all pages"
  ON pages FOR ALL
  USING (
    is_workspace_owner(agency_id)
  );

DROP POLICY IF EXISTS "Managers can create pages" ON pages;
CREATE POLICY "Managers can create pages"
  ON pages FOR INSERT
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM agency_members
      WHERE agency_id = pages.agency_id
      AND user_id = auth.uid()
      AND role IN ('workspace_owner', 'owner', 'admin', 'manager')
    )
  );

DROP POLICY IF EXISTS "Admins can delete pages" ON pages;
CREATE POLICY "Admins can delete pages"
  ON pages FOR DELETE
  USING (
    is_agency_admin(agency_id)
  );

-- Update activity_logs policy
DROP POLICY IF EXISTS "Agency members can view their activity logs" ON activity_logs;
CREATE POLICY "Agency members can view their activity logs"
  ON activity_logs FOR SELECT
  USING (
    is_agency_member(agency_id)
  );

-- ================================================
-- VERIFICATION QUERIES (Run these to test)
-- ================================================

-- Test 1: Check if service role bypass policy exists
-- SELECT * FROM pg_policies WHERE tablename = 'agency_members' AND policyname LIKE '%service_role%';

-- Test 2: Check if helper functions exist
-- SELECT routine_name FROM information_schema.routines
-- WHERE routine_schema = 'public'
-- AND routine_name IN ('get_user_agency_id', 'is_agency_admin', 'is_workspace_owner', 'is_agency_member');

-- Test 3: List all current policies on agency_members
-- SELECT policyname, cmd FROM pg_policies WHERE tablename = 'agency_members';

-- ================================================
-- END OF RLS FIX
-- ================================================
