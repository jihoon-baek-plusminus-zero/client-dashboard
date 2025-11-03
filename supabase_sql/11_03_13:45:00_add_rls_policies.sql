-- ================================================
-- Client Dashboard - Row Level Security Policies
-- ================================================
-- Created: 2025-11-03
-- Description: RLS policies for data isolation and access control
-- ================================================

-- ================================================
-- 1. AGENCIES RLS
-- ================================================

ALTER TABLE agencies ENABLE ROW LEVEL SECURITY;

-- Users can only access their agency
CREATE POLICY "Users can access their agency"
  ON agencies FOR ALL
  USING (
    id IN (
      SELECT agency_id FROM agency_members WHERE user_id = auth.uid()
    )
    OR
    id IN (
      SELECT c.agency_id
      FROM client_members cm
      JOIN clients c ON cm.client_id = c.id
      WHERE cm.user_id = auth.uid()
    )
  );

-- ================================================
-- 2. AGENCY MEMBERS RLS
-- ================================================

ALTER TABLE agency_members ENABLE ROW LEVEL SECURITY;

-- Members can view same agency members
CREATE POLICY "Members can view same agency members"
  ON agency_members FOR SELECT
  USING (
    agency_id IN (
      SELECT agency_id FROM agency_members WHERE user_id = auth.uid()
    )
  );

-- Workspace owners and admins can insert members
CREATE POLICY "Admins can insert members"
  ON agency_members FOR INSERT
  WITH CHECK (
    agency_id IN (
      SELECT agency_id FROM agency_members
      WHERE user_id = auth.uid()
      AND role IN ('workspace_owner', 'owner', 'admin')
    )
  );

-- Workspace owners and admins can update members
CREATE POLICY "Admins can update members"
  ON agency_members FOR UPDATE
  USING (
    agency_id IN (
      SELECT agency_id FROM agency_members
      WHERE user_id = auth.uid()
      AND role IN ('workspace_owner', 'owner', 'admin')
    )
  );

-- Workspace owners can delete members
CREATE POLICY "Owners can delete members"
  ON agency_members FOR DELETE
  USING (
    agency_id IN (
      SELECT agency_id FROM agency_members
      WHERE user_id = auth.uid()
      AND role IN ('workspace_owner', 'owner')
    )
  );

-- ================================================
-- 3. CLIENTS RLS
-- ================================================

ALTER TABLE clients ENABLE ROW LEVEL SECURITY;

-- Agency members can access their clients
CREATE POLICY "Agency members can access their clients"
  ON clients FOR ALL
  USING (
    agency_id IN (
      SELECT agency_id FROM agency_members WHERE user_id = auth.uid()
    )
  );

-- ================================================
-- 4. CLIENT MEMBERS RLS
-- ================================================

ALTER TABLE client_members ENABLE ROW LEVEL SECURITY;

-- Client members can view same client members
CREATE POLICY "Client members can view same client"
  ON client_members FOR SELECT
  USING (
    client_id IN (
      SELECT client_id FROM client_members WHERE user_id = auth.uid()
    )
    OR
    client_id IN (
      SELECT c.id FROM clients c
      INNER JOIN agency_members am ON c.agency_id = am.agency_id
      WHERE am.user_id = auth.uid()
    )
  );

-- Agency admins can manage client members
CREATE POLICY "Agency admins can manage client members"
  ON client_members FOR ALL
  USING (
    client_id IN (
      SELECT c.id FROM clients c
      INNER JOIN agency_members am ON c.agency_id = am.agency_id
      WHERE am.user_id = auth.uid()
      AND am.role IN ('workspace_owner', 'owner', 'admin', 'manager')
    )
  );

-- ================================================
-- 5. MEMBER GROUPS RLS
-- ================================================

ALTER TABLE member_groups ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Agency members can access their groups"
  ON member_groups FOR ALL
  USING (
    agency_id IN (
      SELECT agency_id FROM agency_members WHERE user_id = auth.uid()
    )
  );

-- ================================================
-- 6. GROUP MEMBERSHIP RLS
-- ================================================

ALTER TABLE group_agency_members ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Agency members can view group memberships"
  ON group_agency_members FOR SELECT
  USING (
    group_id IN (
      SELECT id FROM member_groups WHERE agency_id IN (
        SELECT agency_id FROM agency_members WHERE user_id = auth.uid()
      )
    )
  );

ALTER TABLE group_client_members ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Members can view client group memberships"
  ON group_client_members FOR SELECT
  USING (
    group_id IN (
      SELECT id FROM member_groups WHERE agency_id IN (
        SELECT agency_id FROM agency_members WHERE user_id = auth.uid()
      )
    )
  );

-- ================================================
-- 7. PROJECTS RLS
-- ================================================

ALTER TABLE projects ENABLE ROW LEVEL SECURITY;

-- Agency members can access their projects
CREATE POLICY "Agency members can access their projects"
  ON projects FOR SELECT
  USING (
    agency_id IN (
      SELECT agency_id FROM agency_members WHERE user_id = auth.uid()
    )
  );

-- Managers and above can create projects
CREATE POLICY "Managers can create projects"
  ON projects FOR INSERT
  WITH CHECK (
    agency_id IN (
      SELECT agency_id FROM agency_members
      WHERE user_id = auth.uid()
      AND role IN ('workspace_owner', 'owner', 'admin', 'manager')
    )
  );

-- Managers and above can update projects
CREATE POLICY "Managers can update projects"
  ON projects FOR UPDATE
  USING (
    agency_id IN (
      SELECT agency_id FROM agency_members
      WHERE user_id = auth.uid()
      AND role IN ('workspace_owner', 'owner', 'admin', 'manager')
    )
  );

-- Admins and above can delete projects
CREATE POLICY "Admins can delete projects"
  ON projects FOR DELETE
  USING (
    agency_id IN (
      SELECT agency_id FROM agency_members
      WHERE user_id = auth.uid()
      AND role IN ('workspace_owner', 'owner', 'admin')
    )
  );

-- ================================================
-- 8. PROJECT RELATIONSHIPS RLS
-- ================================================

ALTER TABLE project_clients ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Agency members can view project clients"
  ON project_clients FOR SELECT
  USING (
    project_id IN (
      SELECT id FROM projects WHERE agency_id IN (
        SELECT agency_id FROM agency_members WHERE user_id = auth.uid()
      )
    )
  );

ALTER TABLE project_agency_members ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Agency members can view project members"
  ON project_agency_members FOR SELECT
  USING (
    project_id IN (
      SELECT id FROM projects WHERE agency_id IN (
        SELECT agency_id FROM agency_members WHERE user_id = auth.uid()
      )
    )
  );

ALTER TABLE project_client_members ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Members can view project client members"
  ON project_client_members FOR SELECT
  USING (
    project_id IN (
      SELECT id FROM projects WHERE agency_id IN (
        SELECT agency_id FROM agency_members WHERE user_id = auth.uid()
      )
    )
  );

-- ================================================
-- 9. PAGES RLS
-- ================================================

ALTER TABLE pages ENABLE ROW LEVEL SECURITY;

-- Workspace owners can access all pages
CREATE POLICY "Workspace owners can access all pages"
  ON pages FOR ALL
  USING (
    agency_id IN (
      SELECT agency_id FROM agency_members
      WHERE user_id = auth.uid()
      AND role IN ('workspace_owner', 'owner')
    )
  );

-- Members can access permitted pages
CREATE POLICY "Members can access permitted pages"
  ON pages FOR SELECT
  USING (
    id IN (
      SELECT page_id FROM page_permissions
      WHERE agency_member_id IN (
        SELECT id FROM agency_members WHERE user_id = auth.uid()
      )
      OR client_member_id IN (
        SELECT id FROM client_members WHERE user_id = auth.uid()
      )
    )
    OR
    -- Members can see pages they created
    id IN (
      SELECT p.id FROM pages p
      WHERE p.agency_id IN (
        SELECT agency_id FROM agency_members WHERE user_id = auth.uid()
      )
    )
  );

-- Editors can update pages
CREATE POLICY "Editors can update pages"
  ON pages FOR UPDATE
  USING (
    id IN (
      SELECT page_id FROM page_permissions
      WHERE permission = 'editor'
      AND (
        agency_member_id IN (
          SELECT id FROM agency_members WHERE user_id = auth.uid()
        )
        OR client_member_id IN (
          SELECT id FROM client_members WHERE user_id = auth.uid()
        )
      )
    )
    OR
    -- Owners can update all pages
    agency_id IN (
      SELECT agency_id FROM agency_members
      WHERE user_id = auth.uid()
      AND role IN ('workspace_owner', 'owner')
    )
  );

-- Managers and above can create pages
CREATE POLICY "Managers can create pages"
  ON pages FOR INSERT
  WITH CHECK (
    agency_id IN (
      SELECT agency_id FROM agency_members
      WHERE user_id = auth.uid()
      AND role IN ('workspace_owner', 'owner', 'admin', 'manager')
    )
  );

-- Admins can delete pages
CREATE POLICY "Admins can delete pages"
  ON pages FOR DELETE
  USING (
    agency_id IN (
      SELECT agency_id FROM agency_members
      WHERE user_id = auth.uid()
      AND role IN ('workspace_owner', 'owner', 'admin')
    )
  );

-- ================================================
-- 10. PAGE PERMISSIONS RLS
-- ================================================

ALTER TABLE page_permissions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Members can view page permissions"
  ON page_permissions FOR SELECT
  USING (
    page_id IN (
      SELECT id FROM pages WHERE agency_id IN (
        SELECT agency_id FROM agency_members WHERE user_id = auth.uid()
      )
    )
  );

-- Editors can manage page permissions
CREATE POLICY "Editors can manage permissions"
  ON page_permissions FOR ALL
  USING (
    page_id IN (
      SELECT page_id FROM page_permissions
      WHERE permission = 'editor'
      AND agency_member_id IN (
        SELECT id FROM agency_members WHERE user_id = auth.uid()
      )
    )
    OR
    page_id IN (
      SELECT id FROM pages WHERE agency_id IN (
        SELECT agency_id FROM agency_members
        WHERE user_id = auth.uid()
        AND role IN ('workspace_owner', 'owner', 'admin')
      )
    )
  );

-- ================================================
-- 11. CHAT MESSAGES RLS
-- ================================================

ALTER TABLE chat_messages ENABLE ROW LEVEL SECURITY;

-- Members with page access can read messages
CREATE POLICY "Members can read messages in permitted pages"
  ON chat_messages FOR SELECT
  USING (
    page_id IN (
      SELECT id FROM pages WHERE agency_id IN (
        SELECT agency_id FROM agency_members WHERE user_id = auth.uid()
      )
    )
    OR
    page_id IN (
      SELECT page_id FROM page_permissions
      WHERE agency_member_id IN (
        SELECT id FROM agency_members WHERE user_id = auth.uid()
      )
      OR client_member_id IN (
        SELECT id FROM client_members WHERE user_id = auth.uid()
      )
    )
  );

-- Members can insert messages in permitted pages
CREATE POLICY "Members can post messages"
  ON chat_messages FOR INSERT
  WITH CHECK (
    page_id IN (
      SELECT page_id FROM page_permissions
      WHERE permission IN ('editor', 'only_me')
      AND (
        agency_member_id IN (
          SELECT id FROM agency_members WHERE user_id = auth.uid()
        )
        OR client_member_id IN (
          SELECT id FROM client_members WHERE user_id = auth.uid()
        )
      )
    )
    OR
    page_id IN (
      SELECT id FROM pages WHERE agency_id IN (
        SELECT agency_id FROM agency_members
        WHERE user_id = auth.uid()
        AND role IN ('workspace_owner', 'owner', 'admin', 'manager')
      )
    )
  );

-- Users can update their own messages
CREATE POLICY "Users can update own messages"
  ON chat_messages FOR UPDATE
  USING (
    agency_member_id IN (
      SELECT id FROM agency_members WHERE user_id = auth.uid()
    )
    OR
    client_member_id IN (
      SELECT id FROM client_members WHERE user_id = auth.uid()
    )
  );

-- Users can delete their own messages
CREATE POLICY "Users can delete own messages"
  ON chat_messages FOR DELETE
  USING (
    agency_member_id IN (
      SELECT id FROM agency_members WHERE user_id = auth.uid()
    )
    OR
    client_member_id IN (
      SELECT id FROM client_members WHERE user_id = auth.uid()
    )
  );

-- ================================================
-- 12. CHAT REACTIONS RLS
-- ================================================

ALTER TABLE chat_reactions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Members can view reactions"
  ON chat_reactions FOR SELECT
  USING (
    message_id IN (
      SELECT id FROM chat_messages WHERE page_id IN (
        SELECT page_id FROM page_permissions
        WHERE agency_member_id IN (
          SELECT id FROM agency_members WHERE user_id = auth.uid()
        )
        OR client_member_id IN (
          SELECT id FROM client_members WHERE user_id = auth.uid()
        )
      )
    )
  );

CREATE POLICY "Members can add reactions"
  ON chat_reactions FOR INSERT
  WITH CHECK (
    message_id IN (
      SELECT id FROM chat_messages WHERE page_id IN (
        SELECT page_id FROM page_permissions
        WHERE agency_member_id IN (
          SELECT id FROM agency_members WHERE user_id = auth.uid()
        )
        OR client_member_id IN (
          SELECT id FROM client_members WHERE user_id = auth.uid()
        )
      )
    )
  );

-- ================================================
-- 13. BOARDS RLS
-- ================================================

ALTER TABLE boards ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Members can access boards in permitted pages"
  ON boards FOR ALL
  USING (
    page_id IN (
      SELECT id FROM pages WHERE agency_id IN (
        SELECT agency_id FROM agency_members WHERE user_id = auth.uid()
      )
    )
    OR
    page_id IN (
      SELECT page_id FROM page_permissions
      WHERE agency_member_id IN (
        SELECT id FROM agency_members WHERE user_id = auth.uid()
      )
      OR client_member_id IN (
        SELECT id FROM client_members WHERE user_id = auth.uid()
      )
    )
  );

-- ================================================
-- 14. BOARD CARDS RLS
-- ================================================

ALTER TABLE board_cards ENABLE ROW LEVEL SECURITY;

-- Members can read cards
CREATE POLICY "Members can read cards"
  ON board_cards FOR SELECT
  USING (
    board_id IN (
      SELECT id FROM boards WHERE page_id IN (
        SELECT page_id FROM page_permissions
        WHERE agency_member_id IN (
          SELECT id FROM agency_members WHERE user_id = auth.uid()
        )
        OR client_member_id IN (
          SELECT id FROM client_members WHERE user_id = auth.uid()
        )
      )
    )
  );

-- Editors can create cards
CREATE POLICY "Editors can create cards"
  ON board_cards FOR INSERT
  WITH CHECK (
    board_id IN (
      SELECT id FROM boards WHERE page_id IN (
        SELECT page_id FROM page_permissions
        WHERE permission IN ('editor', 'only_me')
        AND (
          agency_member_id IN (
            SELECT id FROM agency_members WHERE user_id = auth.uid()
          )
          OR client_member_id IN (
            SELECT id FROM client_members WHERE user_id = auth.uid()
          )
        )
      )
    )
  );

-- Editors can update cards, only_me can update assigned cards
CREATE POLICY "Members can update cards"
  ON board_cards FOR UPDATE
  USING (
    board_id IN (
      SELECT id FROM boards WHERE page_id IN (
        SELECT page_id FROM page_permissions
        WHERE permission = 'editor'
        AND (
          agency_member_id IN (
            SELECT id FROM agency_members WHERE user_id = auth.uid()
          )
          OR client_member_id IN (
            SELECT id FROM client_members WHERE user_id = auth.uid()
          )
        )
      )
    )
    OR
    -- Only_me users can update their assigned cards
    (
      id IN (
        SELECT card_id FROM board_card_members
        WHERE agency_member_id IN (
          SELECT id FROM agency_members WHERE user_id = auth.uid()
        )
        OR client_member_id IN (
          SELECT id FROM client_members WHERE user_id = auth.uid()
        )
      )
      AND
      board_id IN (
        SELECT id FROM boards WHERE page_id IN (
          SELECT page_id FROM page_permissions
          WHERE permission = 'only_me'
          AND (
            agency_member_id IN (
              SELECT id FROM agency_members WHERE user_id = auth.uid()
            )
            OR client_member_id IN (
              SELECT id FROM client_members WHERE user_id = auth.uid()
            )
          )
        )
      )
    )
  );

-- ================================================
-- 15. BOARD CARD MEMBERS RLS
-- ================================================

ALTER TABLE board_card_members ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Members can view card assignments"
  ON board_card_members FOR SELECT
  USING (
    card_id IN (
      SELECT id FROM board_cards WHERE board_id IN (
        SELECT id FROM boards WHERE page_id IN (
          SELECT page_id FROM page_permissions
          WHERE agency_member_id IN (
            SELECT id FROM agency_members WHERE user_id = auth.uid()
          )
          OR client_member_id IN (
            SELECT id FROM client_members WHERE user_id = auth.uid()
          )
        )
      )
    )
  );

-- ================================================
-- 16. BOARD CARD COMMENTS RLS
-- ================================================

ALTER TABLE board_card_comments ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Members can view card comments"
  ON board_card_comments FOR SELECT
  USING (
    card_id IN (
      SELECT id FROM board_cards WHERE board_id IN (
        SELECT id FROM boards WHERE page_id IN (
          SELECT page_id FROM page_permissions
          WHERE agency_member_id IN (
            SELECT id FROM agency_members WHERE user_id = auth.uid()
          )
          OR client_member_id IN (
            SELECT id FROM client_members WHERE user_id = auth.uid()
          )
        )
      )
    )
  );

CREATE POLICY "Members can add card comments"
  ON board_card_comments FOR INSERT
  WITH CHECK (
    card_id IN (
      SELECT id FROM board_cards WHERE board_id IN (
        SELECT id FROM boards WHERE page_id IN (
          SELECT page_id FROM page_permissions
          WHERE permission IN ('editor', 'only_me')
          AND (
            agency_member_id IN (
              SELECT id FROM agency_members WHERE user_id = auth.uid()
            )
            OR client_member_id IN (
              SELECT id FROM client_members WHERE user_id = auth.uid()
            )
          )
        )
      )
    )
  );

-- ================================================
-- 17. ACTIVITY LOGS RLS
-- ================================================

ALTER TABLE activity_logs ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Agency members can view their activity logs"
  ON activity_logs FOR SELECT
  USING (
    agency_id IN (
      SELECT agency_id FROM agency_members WHERE user_id = auth.uid()
    )
  );

CREATE POLICY "System can insert activity logs"
  ON activity_logs FOR INSERT
  WITH CHECK (true);

-- ================================================
-- END OF RLS POLICIES
-- ================================================
