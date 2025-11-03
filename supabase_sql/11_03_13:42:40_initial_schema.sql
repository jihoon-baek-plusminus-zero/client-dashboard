-- ================================================
-- Client Dashboard - Initial Database Schema
-- ================================================
-- Created: 2025-11-03
-- Description: Complete database schema for Client Dashboard
-- ================================================

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ================================================
-- 1. AGENCIES TABLE
-- ================================================

CREATE TABLE agencies (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),

  -- 기본 정보
  agency_name TEXT NOT NULL,

  -- 로고 & 브랜딩
  favicon_logo_url TEXT,
  square_logo_url TEXT,
  full_logo_url TEXT,
  dashboard_thumbnail_url TEXT,

  -- 메타데이터
  dashboard_meta_title TEXT,
  dashboard_meta_description TEXT,
  dashboard_name TEXT,

  -- 커스텀 도메인 & 연동
  custom_subdomain TEXT UNIQUE,
  custom_domain TEXT UNIQUE,
  custom_email TEXT,
  custom_kakao_api_key TEXT,

  -- 로그인 페이지 커스터마이징
  login_logo_url TEXT,
  login_accent_color TEXT DEFAULT '#3B82F6',
  login_text_color TEXT DEFAULT '#1F2937',
  login_bg_color TEXT DEFAULT '#FFFFFF',
  login_title TEXT,
  login_description TEXT,

  -- 테마 & 컬러
  theme_accent_color TEXT DEFAULT '#3B82F6',
  theme_bg_color TEXT DEFAULT '#FFFFFF',
  theme_nav_text_color TEXT DEFAULT '#374151',
  theme_nav_accent_color TEXT DEFAULT '#3B82F6',
  theme_sidebar_bg_color TEXT DEFAULT '#F9FAFB',
  theme_sidebar_text_color TEXT DEFAULT '#374151',
  theme_sidebar_accent_color TEXT DEFAULT '#3B82F6',
  theme_corner_rounded BOOLEAN DEFAULT true,

  -- 이메일 설정
  email_logo_url TEXT,
  email_accent_color TEXT DEFAULT '#3B82F6',
  email_text_color TEXT DEFAULT '#1F2937',
  email_custom_signature TEXT,

  -- 요금제 (추후 확장)
  subscription_plan TEXT DEFAULT 'free',
  subscription_status TEXT DEFAULT 'active'
);

-- 인덱스
CREATE INDEX idx_agencies_subdomain ON agencies(custom_subdomain);
CREATE INDEX idx_agencies_domain ON agencies(custom_domain);

-- ================================================
-- 2. AGENCY MEMBERS TABLE
-- ================================================

CREATE TYPE agency_member_role AS ENUM (
  'workspace_owner',
  'owner',
  'admin',
  'manager',
  'member'
);

CREATE TABLE agency_members (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),

  -- 관계
  agency_id UUID NOT NULL REFERENCES agencies(id) ON DELETE CASCADE,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,

  -- 기본 정보
  display_name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  phone_number TEXT,
  description TEXT,
  profile_image_url TEXT,

  -- 권한
  role agency_member_role NOT NULL DEFAULT 'member',

  -- 커스텀 URL (JSON 배열)
  custom_urls JSONB DEFAULT '[]'::jsonb,
  -- 예시: [{"title": "Portfolio", "url": "https://..."}]

  UNIQUE(agency_id, email)
);

-- 인덱스
CREATE INDEX idx_agency_members_agency ON agency_members(agency_id);
CREATE INDEX idx_agency_members_user ON agency_members(user_id);
CREATE INDEX idx_agency_members_email ON agency_members(email);
CREATE INDEX idx_agency_members_role ON agency_members(role);

-- ================================================
-- 3. CLIENTS TABLE
-- ================================================

CREATE TABLE clients (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),

  -- 관계
  agency_id UUID NOT NULL REFERENCES agencies(id) ON DELETE CASCADE,

  -- 기본 정보
  display_name TEXT NOT NULL,
  client_id_code TEXT,
  logo_url TEXT,

  UNIQUE(agency_id, client_id_code)
);

-- 인덱스
CREATE INDEX idx_clients_agency ON clients(agency_id);

-- ================================================
-- 4. CLIENT MEMBERS TABLE
-- ================================================

CREATE TABLE client_members (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),

  -- 관계
  client_id UUID NOT NULL REFERENCES clients(id) ON DELETE CASCADE,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,

  -- 기본 정보
  display_name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  phone_number TEXT,
  description TEXT,
  profile_image_url TEXT,

  UNIQUE(client_id, email)
);

-- 인덱스
CREATE INDEX idx_client_members_client ON client_members(client_id);
CREATE INDEX idx_client_members_user ON client_members(user_id);
CREATE INDEX idx_client_members_email ON client_members(email);

-- ================================================
-- 5. MEMBER GROUPS TABLE
-- ================================================

CREATE TABLE member_groups (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),

  -- 관계
  agency_id UUID NOT NULL REFERENCES agencies(id) ON DELETE CASCADE,

  -- 기본 정보
  group_name TEXT NOT NULL,
  group_id_code TEXT,

  UNIQUE(agency_id, group_id_code)
);

-- 인덱스
CREATE INDEX idx_member_groups_agency ON member_groups(agency_id);

-- 그룹 멤버십 테이블 (N:M)
CREATE TABLE group_agency_members (
  group_id UUID REFERENCES member_groups(id) ON DELETE CASCADE,
  agency_member_id UUID REFERENCES agency_members(id) ON DELETE CASCADE,
  added_at TIMESTAMPTZ DEFAULT NOW(),
  PRIMARY KEY (group_id, agency_member_id)
);

CREATE TABLE group_client_members (
  group_id UUID REFERENCES member_groups(id) ON DELETE CASCADE,
  client_member_id UUID REFERENCES client_members(id) ON DELETE CASCADE,
  added_at TIMESTAMPTZ DEFAULT NOW(),
  PRIMARY KEY (group_id, client_member_id)
);

-- 인덱스
CREATE INDEX idx_group_agency_members_group ON group_agency_members(group_id);
CREATE INDEX idx_group_agency_members_member ON group_agency_members(agency_member_id);
CREATE INDEX idx_group_client_members_group ON group_client_members(group_id);
CREATE INDEX idx_group_client_members_member ON group_client_members(client_member_id);

-- ================================================
-- 6. PROJECTS TABLE
-- ================================================

CREATE TABLE projects (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),

  -- 관계
  agency_id UUID NOT NULL REFERENCES agencies(id) ON DELETE CASCADE,

  -- 기본 정보
  display_name TEXT NOT NULL,
  project_id_code TEXT,
  logo_url TEXT,

  UNIQUE(agency_id, project_id_code)
);

-- 인덱스
CREATE INDEX idx_projects_agency ON projects(agency_id);

-- 프로젝트 관계 테이블 (N:M)
CREATE TABLE project_clients (
  project_id UUID REFERENCES projects(id) ON DELETE CASCADE,
  client_id UUID REFERENCES clients(id) ON DELETE CASCADE,
  added_at TIMESTAMPTZ DEFAULT NOW(),
  PRIMARY KEY (project_id, client_id)
);

CREATE TABLE project_agency_members (
  project_id UUID REFERENCES projects(id) ON DELETE CASCADE,
  agency_member_id UUID REFERENCES agency_members(id) ON DELETE CASCADE,
  added_at TIMESTAMPTZ DEFAULT NOW(),
  PRIMARY KEY (project_id, agency_member_id)
);

CREATE TABLE project_client_members (
  project_id UUID REFERENCES projects(id) ON DELETE CASCADE,
  client_member_id UUID REFERENCES client_members(id) ON DELETE CASCADE,
  added_at TIMESTAMPTZ DEFAULT NOW(),
  PRIMARY KEY (project_id, client_member_id)
);

-- 인덱스
CREATE INDEX idx_project_clients_project ON project_clients(project_id);
CREATE INDEX idx_project_clients_client ON project_clients(client_id);
CREATE INDEX idx_project_agency_members_project ON project_agency_members(project_id);
CREATE INDEX idx_project_agency_members_member ON project_agency_members(agency_member_id);
CREATE INDEX idx_project_client_members_project ON project_client_members(project_id);
CREATE INDEX idx_project_client_members_member ON project_client_members(client_member_id);

-- ================================================
-- 7. PAGES TABLE
-- ================================================

CREATE TYPE page_type AS ENUM ('folder', 'chat', 'board', 'embed');
CREATE TYPE page_permission AS ENUM ('viewer', 'only_me', 'editor');

CREATE TABLE pages (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),

  -- 관계
  agency_id UUID NOT NULL REFERENCES agencies(id) ON DELETE CASCADE,
  parent_page_id UUID REFERENCES pages(id) ON DELETE CASCADE,

  -- 기본 정보
  display_title TEXT NOT NULL,
  description TEXT,
  icon_url TEXT,
  page_type page_type NOT NULL,

  -- 폴더 전용: 클라이언트/프로젝트 연결
  linked_client_id UUID REFERENCES clients(id) ON DELETE SET NULL,
  linked_project_id UUID REFERENCES projects(id) ON DELETE SET NULL,

  -- 임베드 전용
  embed_url TEXT,
  embed_html TEXT,

  -- 순서 (사이드바 정렬용)
  sort_order INTEGER DEFAULT 0
);

-- 인덱스
CREATE INDEX idx_pages_agency ON pages(agency_id);
CREATE INDEX idx_pages_parent ON pages(parent_page_id);
CREATE INDEX idx_pages_type ON pages(page_type);
CREATE INDEX idx_pages_linked_client ON pages(linked_client_id);
CREATE INDEX idx_pages_linked_project ON pages(linked_project_id);

-- 페이지 권한 테이블 (N:M)
CREATE TABLE page_permissions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  page_id UUID NOT NULL REFERENCES pages(id) ON DELETE CASCADE,

  -- 멤버 (둘 중 하나만 설정)
  agency_member_id UUID REFERENCES agency_members(id) ON DELETE CASCADE,
  client_member_id UUID REFERENCES client_members(id) ON DELETE CASCADE,

  -- 권한
  permission page_permission NOT NULL DEFAULT 'viewer',
  granted_at TIMESTAMPTZ DEFAULT NOW(),

  CHECK (
    (agency_member_id IS NOT NULL AND client_member_id IS NULL) OR
    (agency_member_id IS NULL AND client_member_id IS NOT NULL)
  ),
  UNIQUE(page_id, agency_member_id),
  UNIQUE(page_id, client_member_id)
);

-- 인덱스
CREATE INDEX idx_page_permissions_page ON page_permissions(page_id);
CREATE INDEX idx_page_permissions_agency_member ON page_permissions(agency_member_id);
CREATE INDEX idx_page_permissions_client_member ON page_permissions(client_member_id);

-- ================================================
-- 8. CHAT MESSAGES TABLE
-- ================================================

CREATE TABLE chat_messages (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),

  -- 관계
  page_id UUID NOT NULL REFERENCES pages(id) ON DELETE CASCADE,
  parent_message_id UUID REFERENCES chat_messages(id) ON DELETE CASCADE,

  -- 작성자 (둘 중 하나)
  agency_member_id UUID REFERENCES agency_members(id) ON DELETE SET NULL,
  client_member_id UUID REFERENCES client_members(id) ON DELETE SET NULL,

  -- 내용
  content TEXT NOT NULL,
  content_format JSONB DEFAULT '{}'::jsonb,

  -- 멘션 & 태그
  mentions JSONB DEFAULT '[]'::jsonb,
  tagged_pages JSONB DEFAULT '[]'::jsonb,

  -- 첨부파일
  attachments JSONB DEFAULT '[]'::jsonb,

  -- 편집/삭제 히스토리
  is_edited BOOLEAN DEFAULT false,
  is_deleted BOOLEAN DEFAULT false,
  edit_history JSONB DEFAULT '[]'::jsonb,

  CHECK (
    (agency_member_id IS NOT NULL AND client_member_id IS NULL) OR
    (agency_member_id IS NULL AND client_member_id IS NOT NULL)
  )
);

-- 인덱스
CREATE INDEX idx_chat_messages_page ON chat_messages(page_id);
CREATE INDEX idx_chat_messages_parent ON chat_messages(parent_message_id);
CREATE INDEX idx_chat_messages_created ON chat_messages(created_at DESC);
CREATE INDEX idx_chat_messages_agency_member ON chat_messages(agency_member_id);
CREATE INDEX idx_chat_messages_client_member ON chat_messages(client_member_id);

-- GIN 인덱스 (JSONB 검색용)
CREATE INDEX idx_chat_messages_mentions ON chat_messages USING GIN (mentions);
CREATE INDEX idx_chat_messages_tagged_pages ON chat_messages USING GIN (tagged_pages);

-- 이모지 반응 테이블
CREATE TABLE chat_reactions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  message_id UUID NOT NULL REFERENCES chat_messages(id) ON DELETE CASCADE,

  -- 반응한 사람
  agency_member_id UUID REFERENCES agency_members(id) ON DELETE CASCADE,
  client_member_id UUID REFERENCES client_members(id) ON DELETE CASCADE,

  emoji TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW(),

  CHECK (
    (agency_member_id IS NOT NULL AND client_member_id IS NULL) OR
    (agency_member_id IS NULL AND client_member_id IS NOT NULL)
  ),
  UNIQUE(message_id, agency_member_id, emoji),
  UNIQUE(message_id, client_member_id, emoji)
);

-- 인덱스
CREATE INDEX idx_chat_reactions_message ON chat_reactions(message_id);

-- 읽음 상태 테이블
CREATE TABLE chat_read_status (
  message_id UUID REFERENCES chat_messages(id) ON DELETE CASCADE,

  -- 읽은 사람
  agency_member_id UUID REFERENCES agency_members(id) ON DELETE CASCADE,
  client_member_id UUID REFERENCES client_members(id) ON DELETE CASCADE,

  read_at TIMESTAMPTZ DEFAULT NOW(),

  CHECK (
    (agency_member_id IS NOT NULL AND client_member_id IS NULL) OR
    (agency_member_id IS NULL AND client_member_id IS NOT NULL)
  )
);

-- 인덱스
CREATE INDEX idx_chat_read_status_message ON chat_read_status(message_id);
CREATE INDEX idx_chat_read_status_agency_member ON chat_read_status(agency_member_id);
CREATE INDEX idx_chat_read_status_client_member ON chat_read_status(client_member_id);

-- 채팅 알림 설정 테이블 (페이지별)
CREATE TABLE chat_notification_settings (
  page_id UUID REFERENCES pages(id) ON DELETE CASCADE,

  -- 설정한 사람
  agency_member_id UUID REFERENCES agency_members(id) ON DELETE CASCADE,
  client_member_id UUID REFERENCES client_members(id) ON DELETE CASCADE,

  notification_mode TEXT DEFAULT 'all', -- 'all', 'mentions', 'off'

  CHECK (
    (agency_member_id IS NOT NULL AND client_member_id IS NULL) OR
    (agency_member_id IS NULL AND client_member_id IS NOT NULL)
  )
);

-- 인덱스
CREATE INDEX idx_chat_notification_settings_page ON chat_notification_settings(page_id);

-- ================================================
-- 9. BOARDS TABLE
-- ================================================

CREATE TABLE boards (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  page_id UUID UNIQUE NOT NULL REFERENCES pages(id) ON DELETE CASCADE,

  -- 보드 설정
  columns JSONB NOT NULL DEFAULT '[]'::jsonb,
  -- 예시: [{"id": "col1", "name": "To Do", "color": "#EF4444", "order": 0}]

  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 인덱스
CREATE INDEX idx_boards_page ON boards(page_id);

-- ================================================
-- 10. BOARD CARDS TABLE
-- ================================================

CREATE TABLE board_cards (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),

  -- 관계
  board_id UUID NOT NULL REFERENCES boards(id) ON DELETE CASCADE,
  parent_card_id UUID REFERENCES board_cards(id) ON DELETE CASCADE,

  -- 기본 정보
  title TEXT NOT NULL,
  description TEXT,

  -- 상태 & 순서
  status_column_id TEXT NOT NULL,
  sort_order INTEGER DEFAULT 0,

  -- 일정
  due_date TIMESTAMPTZ,
  scheduled_start_date TIMESTAMPTZ,
  scheduled_end_date TIMESTAMPTZ,

  -- 커스텀 필드
  custom_fields JSONB DEFAULT '{}'::jsonb,

  -- 라벨/태그
  labels JSONB DEFAULT '[]'::jsonb,

  -- 체크리스트
  checklist JSONB DEFAULT '[]'::jsonb
);

-- 인덱스
CREATE INDEX idx_board_cards_board ON board_cards(board_id);
CREATE INDEX idx_board_cards_status ON board_cards(status_column_id);
CREATE INDEX idx_board_cards_parent ON board_cards(parent_card_id);
CREATE INDEX idx_board_cards_due_date ON board_cards(due_date) WHERE due_date IS NOT NULL;

-- 카드 멤버 테이블 (N:M)
CREATE TABLE board_card_members (
  card_id UUID REFERENCES board_cards(id) ON DELETE CASCADE,
  agency_member_id UUID REFERENCES agency_members(id) ON DELETE CASCADE,
  client_member_id UUID REFERENCES client_members(id) ON DELETE CASCADE,
  assigned_at TIMESTAMPTZ DEFAULT NOW(),

  CHECK (
    (agency_member_id IS NOT NULL AND client_member_id IS NULL) OR
    (agency_member_id IS NULL AND client_member_id IS NOT NULL)
  )
);

-- 인덱스
CREATE INDEX idx_board_card_members_card ON board_card_members(card_id);
CREATE INDEX idx_board_card_members_agency_member ON board_card_members(agency_member_id);
CREATE INDEX idx_board_card_members_client_member ON board_card_members(client_member_id);

-- 카드 첨부파일 테이블
CREATE TABLE board_card_attachments (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  card_id UUID NOT NULL REFERENCES board_cards(id) ON DELETE CASCADE,
  file_name TEXT NOT NULL,
  file_url TEXT NOT NULL,
  file_size BIGINT,
  mime_type TEXT,
  uploaded_by_agency_member_id UUID REFERENCES agency_members(id),
  uploaded_by_client_member_id UUID REFERENCES client_members(id),
  uploaded_at TIMESTAMPTZ DEFAULT NOW()
);

-- 인덱스
CREATE INDEX idx_board_card_attachments_card ON board_card_attachments(card_id);

-- 카드 댓글 테이블
CREATE TABLE board_card_comments (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  card_id UUID NOT NULL REFERENCES board_cards(id) ON DELETE CASCADE,
  parent_comment_id UUID REFERENCES board_card_comments(id) ON DELETE CASCADE,

  -- 작성자
  agency_member_id UUID REFERENCES agency_members(id) ON DELETE SET NULL,
  client_member_id UUID REFERENCES client_members(id) ON DELETE SET NULL,

  content TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  is_edited BOOLEAN DEFAULT false,

  CHECK (
    (agency_member_id IS NOT NULL AND client_member_id IS NULL) OR
    (agency_member_id IS NULL AND client_member_id IS NOT NULL)
  )
);

-- 인덱스
CREATE INDEX idx_board_card_comments_card ON board_card_comments(card_id);
CREATE INDEX idx_board_card_comments_parent ON board_card_comments(parent_comment_id);

-- ================================================
-- 11. ACTIVITY LOGS TABLE
-- ================================================

CREATE TYPE activity_action AS ENUM (
  'create', 'update', 'delete', 'move', 'assign', 'unassign',
  'comment', 'attach', 'status_change', 'permission_change'
);

CREATE TABLE activity_logs (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  created_at TIMESTAMPTZ DEFAULT NOW(),

  -- 에이전시
  agency_id UUID NOT NULL REFERENCES agencies(id) ON DELETE CASCADE,

  -- 액션 수행자
  agency_member_id UUID REFERENCES agency_members(id) ON DELETE SET NULL,
  client_member_id UUID REFERENCES client_members(id) ON DELETE SET NULL,

  -- 액션 정보
  action activity_action NOT NULL,
  entity_type TEXT NOT NULL,
  entity_id UUID NOT NULL,

  -- 변경 내용
  changes JSONB DEFAULT '{}'::jsonb,
  previous_state JSONB,

  -- 메타데이터
  ip_address INET,
  user_agent TEXT,

  CHECK (
    (agency_member_id IS NOT NULL AND client_member_id IS NULL) OR
    (agency_member_id IS NULL AND client_member_id IS NOT NULL)
  )
);

-- 인덱스
CREATE INDEX idx_activity_logs_agency ON activity_logs(agency_id);
CREATE INDEX idx_activity_logs_entity ON activity_logs(entity_type, entity_id);
CREATE INDEX idx_activity_logs_created ON activity_logs(created_at DESC);
CREATE INDEX idx_activity_logs_actor_agency ON activity_logs(agency_member_id);
CREATE INDEX idx_activity_logs_actor_client ON activity_logs(client_member_id);

-- ================================================
-- HELPER FUNCTIONS
-- ================================================

-- 현재 사용자의 에이전시 ID 가져오기
CREATE OR REPLACE FUNCTION get_user_agency_id() RETURNS UUID AS $$
  SELECT agency_id FROM agency_members WHERE user_id = auth.uid() LIMIT 1;
$$ LANGUAGE SQL SECURITY DEFINER;

-- 클라이언트 멤버의 에이전시 ID 가져오기
CREATE OR REPLACE FUNCTION get_client_agency_id() RETURNS UUID AS $$
  SELECT c.agency_id
  FROM client_members cm
  JOIN clients c ON cm.client_id = c.id
  WHERE cm.user_id = auth.uid() LIMIT 1;
$$ LANGUAGE SQL SECURITY DEFINER;

-- ================================================
-- TRIGGERS
-- ================================================

-- updated_at 자동 업데이트 함수
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- updated_at 트리거 적용
CREATE TRIGGER update_agencies_updated_at BEFORE UPDATE ON agencies
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_agency_members_updated_at BEFORE UPDATE ON agency_members
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_clients_updated_at BEFORE UPDATE ON clients
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_client_members_updated_at BEFORE UPDATE ON client_members
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_member_groups_updated_at BEFORE UPDATE ON member_groups
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_projects_updated_at BEFORE UPDATE ON projects
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_pages_updated_at BEFORE UPDATE ON pages
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_chat_messages_updated_at BEFORE UPDATE ON chat_messages
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_boards_updated_at BEFORE UPDATE ON boards
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_board_cards_updated_at BEFORE UPDATE ON board_cards
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- 카드 이동 히스토리 로깅
CREATE OR REPLACE FUNCTION log_card_move() RETURNS TRIGGER AS $$
BEGIN
  IF OLD.status_column_id != NEW.status_column_id THEN
    INSERT INTO activity_logs (
      agency_id,
      agency_member_id,
      action,
      entity_type,
      entity_id,
      changes
    ) VALUES (
      (SELECT p.agency_id FROM boards b
       JOIN pages p ON b.page_id = p.id
       WHERE b.id = NEW.board_id),
      (SELECT id FROM agency_members WHERE user_id = auth.uid()),
      'status_change',
      'board_card',
      NEW.id,
      jsonb_build_object(
        'from', OLD.status_column_id,
        'to', NEW.status_column_id
      )
    );
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

CREATE TRIGGER card_move_trigger
  AFTER UPDATE ON board_cards
  FOR EACH ROW
  EXECUTE FUNCTION log_card_move();

-- ================================================
-- INITIAL DATA (Optional)
-- ================================================

-- 기본 보드 컬럼 설정 예시
-- INSERT INTO boards (page_id, columns) VALUES (
--   'some-page-id',
--   '[
--     {"id": "todo", "name": "To Do", "color": "#94A3B8", "order": 0},
--     {"id": "in_progress", "name": "In Progress", "color": "#F59E0B", "order": 1},
--     {"id": "done", "name": "Done", "color": "#10B981", "order": 2}
--   ]'::jsonb
-- );

-- ================================================
-- END OF SCHEMA
-- ================================================
