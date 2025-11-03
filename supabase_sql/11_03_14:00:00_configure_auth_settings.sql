-- ================================================
-- Client Dashboard - Auth Configuration
-- ================================================
-- Created: 2025-11-03
-- Description: Configure Supabase Auth settings
-- ================================================

-- This file documents the manual Auth configuration needed in Supabase Dashboard
-- Go to: Authentication → URL Configuration

/*
Site URL:
http://localhost:3000

Redirect URLs (add these):
http://localhost:3000/auth/callback
http://app.localhost:3000/auth/callback
https://app.client-dashboard.com/auth/callback

Email Templates:
- Confirmation Email: Update the confirmation link to use {{ .SiteURL }}/auth/callback
- Magic Link: Update to use {{ .SiteURL }}/auth/callback

SMTP Settings (Optional - for production):
- Configure custom SMTP for sending emails with your brand
*/

-- ================================================
-- Additional Auth Helper Functions
-- ================================================

-- Function to get user's agency membership
CREATE OR REPLACE FUNCTION get_user_agency_membership()
RETURNS TABLE (
  agency_id UUID,
  member_id UUID,
  role TEXT,
  display_name TEXT
) AS $$
BEGIN
  RETURN QUERY
  SELECT
    am.agency_id,
    am.id AS member_id,
    am.role::TEXT,
    am.display_name
  FROM agency_members am
  WHERE am.user_id = auth.uid()
  LIMIT 1;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Function to check if user has agency
CREATE OR REPLACE FUNCTION user_has_agency()
RETURNS BOOLEAN AS $$
  SELECT EXISTS (
    SELECT 1 FROM agency_members WHERE user_id = auth.uid()
  );
$$ LANGUAGE SQL SECURITY DEFINER;

-- ================================================
-- END OF AUTH CONFIGURATION
-- ================================================
