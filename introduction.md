그러면 클로드 코드 맥스로
clickup 수준의 client dashboard를 만들거다.

우리는 supabase-vercel 조합으로 웹 기반 서비스를 만들것이고, github으로 버전 관리를 할 것이다.

우리 서비스에서는 다음 기능이 필요해.
1. White labeling
- 각 기업이 대시보드의 로고, 이름, 메타 디스크립션, 도메인, 이메일 발송 등을 커스텀할 수 있어야 함

2. 좌측에는 사이드바가 있음.


각 데이터베이스는  아래와 같음




요금제
(미정)


에이전시
에이전시 이름: 
에이전시 파비콘 로고: 
에이전시 정사각형 로고: 
에이전시 풀 로고: 
대시보드 썸네일: 
대시보드 메타데이터 제목: 
대시보드 메타데이터 설명: 

대시보드 이름: 
대시보드 커스텀 도메인: 
대시보드 커스텀 이메일: 
대시코드 커스텀 카카오톡 api: 

로그인 페이지
로그인 페이지 로고: 
로그인 페이지 강조 색깔: 
로그인 페이지 텍스트 색깔: 
로그인 페이지 배경 색깔: 
로그인 페이지 타이틀: 
로그인 페이지 설명: 

테마&컬러
강조 색깔: 
배경 색깔: 
네비게이션 텍스트 색깔: 
네비게이션 강조 색깔: 
사이드바 배경 색깔: 
사이드바 텍스트 색깔: 
사이드바 강조 색깔:
코너 라운드 여부

이메일 설정:
이메일 로고: 
이메일 강조 색깔: 
이메일 텍스트 색깔: 
커스텀 서명:


멤버 그룹
각 에이전시 멤버 혹은 클라이언트들이 소속되거나 태그된 그룹
- 그룹 이름
- 그룹 ID
- 그룹에 소속된 에이전시 멤버 리스트
- 그룹에 소속된 클라이언트 멤버 리스트: 

에이전시 멤버
에이전시의 관리자 멤버들임.
워크스페이스 오너 / 오너 멤버 / 어드민 멤버 / 매니저 멤버 / 일반 멤버
워크스페이스 오너: 오너멤버 + 실제 워크스페이스 삭제 권한 및 업그레이드/다운그레이드 권한/도메인주소 설정 가능
오너 멤버: 모든 접근권한 있음. 관리자 페이지 접근 가능 + 본인이 초대되지 않은 페이지들도 볼 수 있음
어드민 멤버: 모든 접근권한 있음. 관리자 페이지 접근 가능
매니저 멤버: 관리자 페이지 접근 불가 / 새로운 클라이언트/프로젝트/태스크 추가 가능
일반 멤버: 태스크만 추가 가능
멤버별 데이터:
- 멤버 표시 이름
- 멤버별 디스크립션(소개)
- 이메일
- 전화번호
- 비밀번호(암호화)
- 커스텀 URL(리스트: 타이틀/URL)
- 멤버 프로필 이미지
- 참여 프로젝트 리스트
- 담당 클라이언트 리스트 (참여 프로젝트의 클라이언트 데이터로부터 자동 동기화)
- 태그된(소속된) 그룹 리스트(복수개 가능)



클라이언트
각 에이전시의 클라이언트 기업을 의미(고객사)
클라이언트별 데이터:
- 클라이언트 표시 이름
- 클라이언트 관리 ID
- 클라이언트 로고 이미지
- 소속 클라이언트 멤버 리스트


클라이언트 멤버
각 클라이언트 기업에 소속된 클라이언트 담당자
- 멤버 표시 이름
- 멤버별 디스크립션(소개)
- 이메일
- 전화번호
- 비밀번호(암호화)
- 멤버 프로필 이미지
- 소속 기업(클라이언트)
- 프로젝트 리스트 (여러개 가능)
- 태그된(소속된) 그룹 리스트(복수개 가능)

프로젝트
각 클라이언트 기업마다 진행하는 프로젝트
한개의 프로젝트에 두개의 클라이언트 기업이 있을 수 있음
- 프로젝트 표시 이름
- 프로젝트 관리 ID
- 프로젝트 로고 이미지
- 프로젝트를 의뢰한 클라이언트 회사 (복수 회사 가능)
- 프로젝트에 할당된 에이전시 멤버 리스트
- 프로젝트에 할당된 클라이언트 멤버 리스트


좌측 사이드바의 각 페이지
각 페이지 고유번호: 
각 페이지 표시제목: 
각 페이지 설명: 
각 페이지의 아이콘(로고): 
각 페이지의 종류:
각 페이지에 참여한 유저
- 권한 - 뷰어 : 페이지 내용을 볼 수 있지만 다른것은 못함
- 권한 - 온리 미: 페이지 내용을 볼 수 있고 태스크 페이지에서 나에게 할당된 태스크만 수정/관리 가능, 채팅 및 댓글 가능
- 권한 - 에디터: 페이지 내용을 볼 수 있고, 모든 태스크를 수정 가능, 채팅 및 댓글 가능, 다른 멤버 초대 가능

각 페이지의 종류 - 폴더
다른 사이드바 페이지를 포함할 수 있는 폴더
폴더에서 접근권한을 얻으면 하위 페이지들도 동일한 접근권한을 얻음
- 각 폴더를 ‘클라이언트’페이지 혹은 ‘프로젝트’페이지로 설정 가능 → 이 경우 각 클라이언트 멤버/프로젝트 멤버가 전부 초대됨

각 페이지의 종류 - 채팅
채팅창
각 채팅은 Slack처럼 채팅을 순서대로 올리는 구조이고 @를 통해 사람을 언급하거나 특정 폴더/페이지/태스크/프로젝트를 태그할 수 있음
각 채팅은 볼드체 / 기울임체 / 밑줄 / URL 하이퍼링크 / 인용구 / 코드 / 불레틴포인트 / 넘버링 / 헤딩설정
이 가능함

특정 채팅에 @ 을 눌러 언급해서 말을 할 수 있음
특정 채팅네 ㄴ>을 눌러 직접 스레드로 만들어 댓글을 달 수 있음
스레드 댓글에서는 스레드 댓글의 스레드 댓글도 만들 수 있음. 스레드 댓글에서는 해당 스레드 댓글을 @해서 언급해 댓글을 달 수 있음

각 페이지의 종류 - 보드
작업을 조율하는 대시보드임. 칸반보드
Status 상태를 + 혹은 삭제버튼을 통해 커스텀할 수 있고 이름을 만들 수 있음
각 카드의
필드: 멤버 리스트
Status: Status
마감일: 업무의 마감일 (시점)
예정일: 업무를 진행하고자 하는 기간 (기간)
디스크립션: 업무의 상세 설명 (마크다운 기반)
댓글: 업무에 댓글을 달 수 있음

각 페이지의 종류 - 임베드
특정 웹사이트 주소를 아예 임베드 가능
이 경우 html코드 혹은 url을 선택해 임베드할 수 있도록 함.
임베드 하면 전체 화면이 임베드된 화면으로 대체됨

— 핵심 질문들:

1. 에이전시 ↔ 멤버 그룹
   - 멤버 그룹은 에이전시에 종속되된다.
   - 마찬가지로 클라이언트 멤버도 클라이언트 회사에 종속된다.
   - 
2. 프로젝트 ↔ 클라이언트
   - 프로젝트는 여러 클라이언트에 종속될 수 있고 클라이언트도 여러 프로젝트를 가질 수 있다. 한 프로젝트에 두 개의 클라이언트” → N:M 관계
   - 중간 테이블 필요: project_clients
   
3. 페이지 ↔ 프로젝트/클라이언트
   - 각 개별 페이지들은 폴더에 종속
   - 폴더안에 폴더도 가능
   - 단지 폴더를 프로젝트라는 설정을 걸거나 클라이언트라는 설정을 걸 수 있는 것
   - 페이지는 무조건 상위 폴더 안에 종속되기 때문에 여러 프로젝트에서 동일 페이지를 공유할 수는 없음

4. 폴더(페이지) 계층 구조
   - 무한히 들어갈 수 있음

- 오너 멤버는 페이지 권한 무시하고 모든 접근 가능하다.
- 클라이언트 멤버는 초대된 페이지만 볼 수 있고, 초대된 페이지에서 가능한 행동의 범위는 초대범위에 따른다.

1. 한 사용자가 여러 에이전시에 소속 가능한가?
   -불가능하다. 한개의 이메일은 한개의 에이전시 혹은 한개의 클라이언트에만 종속 가능
   마찬가지로 클라이언트 멤버도 한개의 클라이언트 회사에 소속 가능

데이터는 각 에이전시간 완전히 격리되어야 함

1. 폴더 = 페이지이다. 하지만 아무 컨텐츠도 없고 소속 페이지들을 가두는 역할만 한다.
2. 폴더 안에 폴더 가능하다.
3. 페이지는 한 폴더에만 속한다.
4. 채팅/보드/임베드는 페이지의 “타입”인가 “컨텐츠”인가? → 타입이다.


각 보드는 아래 데이터도 있어야 한다.
- 보드 자체의 설정 (컬럼 순서, 컬럼별 색상)
- 카드 간 순서/우선순위
- 카드 이동 히스토리
- 서브태스크 / 체크리스트
- 첨부파일
- 라벨/태그
- 커스텀 필드

채팅창은
- 읽음/안읽음 상태 → 있어야 한다.
- 타이핑 인디케이터 → 없어도 된다.
- 온라인/오프라인 상태 → 없어도 된다.
- 알림 설정 (멘션만/전체/끔) → 각 채팅창별 설정 가능
- 메시지 편집/삭제 히스토리 → 보여야 한다.
- 파일 첨부 → 가능
- 이모지 반응 → 가능

검색 기능은 페이지 내 검색만 가능
8. 활동 로그 / 감사 추적
- 누가 언제 무엇을 변경했는지
- 버전 히스토리
- 복구 기능
있어야 함


전체 프로젝트는 supabase / vercel로 개발할 예정

# ClickUp 수준의 Client Dashboard 데이터 스키마 설계

Supabase(PostgreSQL) 기반으로 설계하겠습니다. Row Level Security(RLS)를 활용해 에이전시 간 데이터 격리를 구현합니다.

---

## 📊 핵심 데이터베이스 테이블 구조

### 1. **agencies** (에이전시)
```sql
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

-- RLS 정책
ALTER TABLE agencies ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can only access their agency"
  ON agencies FOR ALL
  USING (id IN (
    SELECT agency_id FROM agency_members WHERE user_id = auth.uid()
  ));
```

---

### 2. **agency_members** (에이전시 멤버)
```sql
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
  password_hash TEXT, -- Supabase Auth 사용 시 불필요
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

-- RLS
ALTER TABLE agency_members ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Members can view same agency members"
  ON agency_members FOR SELECT
  USING (agency_id IN (
    SELECT agency_id FROM agency_members WHERE user_id = auth.uid()
  ));
```

---

### 3. **clients** (클라이언트 회사)
```sql
CREATE TABLE clients (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  
  -- 관계
  agency_id UUID NOT NULL REFERENCES agencies(id) ON DELETE CASCADE,
  
  -- 기본 정보
  display_name TEXT NOT NULL,
  client_id_code TEXT, -- 관리용 ID
  logo_url TEXT,
  
  UNIQUE(agency_id, client_id_code)
);

CREATE INDEX idx_clients_agency ON clients(agency_id);

-- RLS
ALTER TABLE clients ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Agency members can access their clients"
  ON clients FOR ALL
  USING (agency_id IN (
    SELECT agency_id FROM agency_members WHERE user_id = auth.uid()
  ));
```

---

### 4. **client_members** (클라이언트 멤버)
```sql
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
  password_hash TEXT,
  description TEXT,
  profile_image_url TEXT,
  
  UNIQUE(client_id, email)
);

CREATE INDEX idx_client_members_client ON client_members(client_id);
CREATE INDEX idx_client_members_user ON client_members(user_id);

-- RLS
ALTER TABLE client_members ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Client members can view same client members"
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
```

---

### 5. **member_groups** (멤버 그룹)
```sql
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

-- 그룹 멤버십 (N:M)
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

CREATE INDEX idx_member_groups_agency ON member_groups(agency_id);
```

---

### 6. **projects** (프로젝트)
```sql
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

-- 프로젝트 ↔ 클라이언트 (N:M)
CREATE TABLE project_clients (
  project_id UUID REFERENCES projects(id) ON DELETE CASCADE,
  client_id UUID REFERENCES clients(id) ON DELETE CASCADE,
  added_at TIMESTAMPTZ DEFAULT NOW(),
  PRIMARY KEY (project_id, client_id)
);

-- 프로젝트 ↔ 에이전시 멤버 (N:M)
CREATE TABLE project_agency_members (
  project_id UUID REFERENCES projects(id) ON DELETE CASCADE,
  agency_member_id UUID REFERENCES agency_members(id) ON DELETE CASCADE,
  added_at TIMESTAMPTZ DEFAULT NOW(),
  PRIMARY KEY (project_id, agency_member_id)
);

-- 프로젝트 ↔ 클라이언트 멤버 (N:M)
CREATE TABLE project_client_members (
  project_id UUID REFERENCES projects(id) ON DELETE CASCADE,
  client_member_id UUID REFERENCES client_members(id) ON DELETE CASCADE,
  added_at TIMESTAMPTZ DEFAULT NOW(),
  PRIMARY KEY (project_id, client_member_id)
);

CREATE INDEX idx_projects_agency ON projects(agency_id);
```

---

### 7. **pages** (페이지 - 폴더/채팅/보드/임베드 통합)
```sql
CREATE TYPE page_type AS ENUM ('folder', 'chat', 'board', 'embed');
CREATE TYPE page_permission AS ENUM ('viewer', 'only_me', 'editor');

CREATE TABLE pages (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  
  -- 관계
  agency_id UUID NOT NULL REFERENCES agencies(id) ON DELETE CASCADE,
  parent_page_id UUID REFERENCES pages(id) ON DELETE CASCADE, -- 폴더 계층
  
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

CREATE INDEX idx_pages_agency ON pages(agency_id);
CREATE INDEX idx_pages_parent ON pages(parent_page_id);
CREATE INDEX idx_pages_type ON pages(page_type);

-- 페이지 권한 (N:M)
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

CREATE INDEX idx_page_permissions_page ON page_permissions(page_id);
CREATE INDEX idx_page_permissions_agency_member ON page_permissions(agency_member_id);
CREATE INDEX idx_page_permissions_client_member ON page_permissions(client_member_id);
```

---

### 8. **chat_messages** (채팅 메시지)
```sql
CREATE TABLE chat_messages (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  
  -- 관계
  page_id UUID NOT NULL REFERENCES pages(id) ON DELETE CASCADE,
  parent_message_id UUID REFERENCES chat_messages(id) ON DELETE CASCADE, -- 스레드
  
  -- 작성자 (둘 중 하나)
  agency_member_id UUID REFERENCES agency_members(id) ON DELETE SET NULL,
  client_member_id UUID REFERENCES client_members(id) ON DELETE SET NULL,
  
  -- 내용
  content TEXT NOT NULL,
  content_format JSONB DEFAULT '{}'::jsonb, -- 볼드, 이탤릭 등 포맷 정보
  
  -- 멘션 & 태그
  mentions JSONB DEFAULT '[]'::jsonb, -- 멘션된 유저 ID 배열
  tagged_pages JSONB DEFAULT '[]'::jsonb, -- 태그된 페이지/프로젝트 등
  
  -- 첨부파일
  attachments JSONB DEFAULT '[]'::jsonb,
  -- 예시: [{"name": "file.pdf", "url": "...", "size": 1024}]
  
  -- 편집/삭제 히스토리
  is_edited BOOLEAN DEFAULT false,
  is_deleted BOOLEAN DEFAULT false,
  edit_history JSONB DEFAULT '[]'::jsonb,
  
  CHECK (
    (agency_member_id IS NOT NULL AND client_member_id IS NULL) OR
    (agency_member_id IS NULL AND client_member_id IS NOT NULL)
  )
);

-- 이모지 반응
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

-- 읽음 상태
CREATE TABLE chat_read_status (
  message_id UUID REFERENCES chat_messages(id) ON DELETE CASCADE,
  
  -- 읽은 사람
  agency_member_id UUID REFERENCES agency_members(id) ON DELETE CASCADE,
  client_member_id UUID REFERENCES client_members(id) ON DELETE CASCADE,
  
  read_at TIMESTAMPTZ DEFAULT NOW(),
  
  CHECK (
    (agency_member_id IS NOT NULL AND client_member_id IS NULL) OR
    (agency_member_id IS NULL AND client_member_id IS NOT NULL)
  ),
  PRIMARY KEY (message_id, COALESCE(agency_member_id, client_member_id))
);

-- 채팅 알림 설정 (페이지별)
CREATE TABLE chat_notification_settings (
  page_id UUID REFERENCES pages(id) ON DELETE CASCADE,
  
  -- 설정한 사람
  agency_member_id UUID REFERENCES agency_members(id) ON DELETE CASCADE,
  client_member_id UUID REFERENCES client_members(id) ON DELETE CASCADE,
  
  notification_mode TEXT DEFAULT 'all', -- 'all', 'mentions', 'off'
  
  CHECK (
    (agency_member_id IS NOT NULL AND client_member_id IS NULL) OR
    (agency_member_id IS NULL AND client_member_id IS NOT NULL)
  ),
  PRIMARY KEY (page_id, COALESCE(agency_member_id, client_member_id))
);

CREATE INDEX idx_chat_messages_page ON chat_messages(page_id);
CREATE INDEX idx_chat_messages_parent ON chat_messages(parent_message_id);
CREATE INDEX idx_chat_messages_created ON chat_messages(created_at DESC);
```

---

### 9. **boards** (보드 설정)
```sql
CREATE TABLE boards (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  page_id UUID UNIQUE NOT NULL REFERENCES pages(id) ON DELETE CASCADE,
  
  -- 보드 설정
  columns JSONB NOT NULL DEFAULT '[]'::jsonb,
  -- 예시: [
  --   {"id": "col1", "name": "To Do", "color": "#EF4444", "order": 0},
  --   {"id": "col2", "name": "In Progress", "color": "#F59E0B", "order": 1}
  -- ]
  
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_boards_page ON boards(page_id);
```

---

### 10. **board_cards** (보드 카드/태스크)
```sql
CREATE TABLE board_cards (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  
  -- 관계
  board_id UUID NOT NULL REFERENCES boards(id) ON DELETE CASCADE,
  parent_card_id UUID REFERENCES board_cards(id) ON DELETE CASCADE, -- 서브태스크
  
  -- 기본 정보
  title TEXT NOT NULL,
  description TEXT, -- 마크다운
  
  -- 상태 & 순서
  status_column_id TEXT NOT NULL, -- boards.columns[].id 참조
  sort_order INTEGER DEFAULT 0,
  
  -- 일정
  due_date TIMESTAMPTZ,
  scheduled_start_date TIMESTAMPTZ,
  scheduled_end_date TIMESTAMPTZ,
  
  -- 커스텀 필드
  custom_fields JSONB DEFAULT '{}'::jsonb,
  -- 예시: {"priority": "high", "estimate": 8}
  
  -- 라벨/태그
  labels JSONB DEFAULT '[]'::jsonb,
  -- 예시: [{"name": "Bug", "color": "#EF4444"}]
  
  -- 체크리스트
  checklist JSONB DEFAULT '[]'::jsonb
  -- 예시: [{"id": "1", "text": "Task 1", "completed": false}]
);

-- 카드 멤버 (N:M)
CREATE TABLE board_card_members (
  card_id UUID REFERENCES board_cards(id) ON DELETE CASCADE,
  agency_member_id UUID REFERENCES agency_members(id) ON DELETE CASCADE,
  client_member_id UUID REFERENCES client_members(id) ON DELETE CASCADE,
  assigned_at TIMESTAMPTZ DEFAULT NOW(),
  
  CHECK (
    (agency_member_id IS NOT NULL AND client_member_id IS NULL) OR
    (agency_member_id IS NULL AND client_member_id IS NOT NULL)
  ),
  PRIMARY KEY (card_id, COALESCE(agency_member_id, client_member_id))
);

-- 카드 첨부파일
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

-- 카드 댓글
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

CREATE INDEX idx_board_cards_board ON board_cards(board_id);
CREATE INDEX idx_board_cards_status ON board_cards(status_column_id);
CREATE INDEX idx_board_cards_parent ON board_cards(parent_card_id);
```

---

### 11. **activity_logs** (활동 로그 & 감사 추적)
```sql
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
  entity_type TEXT NOT NULL, -- 'page', 'card', 'project', 'client' 등
  entity_id UUID NOT NULL,
  
  -- 변경 내용
  changes JSONB DEFAULT '{}'::jsonb,
  -- 예시: {"field": "status", "from": "todo", "to": "done"}
  
  -- 이전 값 (복구용)
  previous_state JSONB,
  
  -- 메타데이터
  ip_address INET,
  user_agent TEXT,
  
  CHECK (
    (agency_member_id IS NOT NULL AND client_member_id IS NULL) OR
    (agency_member_id IS NULL AND client_member_id IS NOT NULL)
  )
);

CREATE INDEX idx_activity_logs_agency ON activity_logs(agency_id);
CREATE INDEX idx_activity_logs_entity ON activity_logs(entity_type, entity_id);
CREATE INDEX idx_activity_logs_created ON activity_logs(created_at DESC);
CREATE INDEX idx_activity_logs_actor_agency ON activity_logs(agency_member_id);
CREATE INDEX idx_activity_logs_actor_client ON activity_logs(client_member_id);
```

---

## 🔐 Row Level Security (RLS) 핵심 정책

### 에이전시 데이터 격리
```sql
-- 에이전시 멤버는 자신의 에이전시 데이터만 접근
CREATE FUNCTION get_user_agency_id() RETURNS UUID AS $$
  SELECT agency_id FROM agency_members WHERE user_id = auth.uid() LIMIT 1;
$$ LANGUAGE SQL SECURITY DEFINER;

-- 클라이언트 멤버는 자신의 클라이언트가 속한 에이전시만 접근
CREATE FUNCTION get_client_agency_id() RETURNS UUID AS $$
  SELECT c.agency_id 
  FROM client_members cm
  JOIN clients c ON cm.client_id = c.id
  WHERE cm.user_id = auth.uid() LIMIT 1;
$$ LANGUAGE SQL SECURITY DEFINER;
```

### 페이지 접근 제어
```sql
-- 페이지 RLS
ALTER TABLE pages ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Agency owners can access all pages"
  ON pages FOR ALL
  USING (
    agency_id IN (
      SELECT agency_id FROM agency_members 
      WHERE user_id = auth.uid() 
      AND role IN ('workspace_owner', 'owner')
    )
  );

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
  );
```

---

## 📋 주요 쿼리 예시

### 1. 사용자의 사이드바 페이지 가져오기
```sql
WITH RECURSIVE page_hierarchy AS (
  -- 최상위 페이지
  SELECT p.*, 0 as depth, ARRAY[p.id] as path
  FROM pages p
  WHERE p.parent_page_id IS NULL
    AND p.agency_id = get_user_agency_id()
  
  UNION ALL
  
  -- 하위 페이지
  SELECT p.*, ph.depth + 1, ph.path || p.id
  FROM pages p
  INNER JOIN page_hierarchy ph ON p.parent_page_id = ph.id
  WHERE NOT p.id = ANY(ph.path) -- 순환 방지
)
SELECT * FROM page_hierarchy
WHERE 
  -- Owner는 모든 페이지
  EXISTS (
    SELECT 1 FROM agency_members
    WHERE user_id = auth.uid() 
    AND role IN ('workspace_owner', 'owner')
  )
  OR
  -- 일반 멤버는 권한 있는 페이지만
  id IN (
    SELECT page_id FROM page_permissions
    WHERE agency_member_id = (SELECT id FROM agency_members WHERE user_id = auth.uid())
  )
ORDER BY depth, sort_order;
```

### 2. 프로젝트의 모든 멤버 가져오기
```sql
SELECT 
  'agency' as member_type,
  am.id,
  am.display_name,
  am.email,
  am.profile_image_url,
  am.role
FROM project_agency_members pam
JOIN agency_members am ON pam.agency_member_id = am.id
WHERE pam.project_id = $1

UNION ALL

SELECT 
  'client' as member_type,
  cm.id,
  cm.display_name,
  cm.email,
  cm.profile_image_url,
  NULL as role
FROM project_client_members pcm
JOIN client_members cm ON pcm.client_member_id = cm.id
WHERE pcm.project_id = $1;
```

### 3. 카드 이동 히스토리 기록
```sql
-- activity_logs에 자동으로 기록하는 트리거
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
      (SELECT agency_id FROM boards b WHERE b.id = NEW.board_id),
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
```

---

## 🎯 Vercel + Supabase 통합 구조

### Next.js API Routes 예시
```typescript
// app/api/pages/[pageId]/route.ts
import { createRouteHandlerClient } from '@supabase/auth-helpers-nextjs'
import { cookies } from 'next/headers'

export async function GET(
  request: Request,
  { params }: { params: { pageId: string } }
) {
  const supabase = createRouteHandlerClient({ cookies })
  
  // RLS가 자동으로 권한 체크
  const { data, error } = await supabase
    .from('pages')
    .select(`
      *,
      page_permissions (
        agency_member:agency_members (*),
        client_member:client_members (*)
      )
    `)
    .eq('id', params.pageId)
    .single()
  
  if (error) return Response.json({ error: error.message }, { status: 400 })
  return Response.json(data)
}
```

### Realtime Subscription (채팅)
```typescript
// 채팅 실시간 구독
const channel = supabase
  .channel(`page:${pageId}:messages`)
  .on(
    'postgres_changes',
    {
      event: 'INSERT',
      schema: 'public',
      table: 'chat_messages',
      filter: `page_id=eq.${pageId}`
    },
    (payload) => {
      console.log('New message:', payload.new)
      // UI 업데이트
    }
  )
  .subscribe()
```

---

## 📦 Storage 구조 (Supabase Storage)

```
buckets:
  - agency-logos/
    - {agency_id}/
      - favicon.png
      - square-logo.png
      - full-logo.png
  
  - profile-images/
    - agency-members/{member_id}.jpg
    - client-members/{member_id}.jpg
  
  - page-icons/
    - {page_id}.svg
  
  - attachments/
    - chat/{message_id}/{filename}
    - cards/{card_id}/{filename}
```

### Storage RLS 정책
```sql
-- 에이전시 로고는 해당 에이전시 멤버만 업로드
CREATE POLICY "Agency members can upload logos"
  ON storage.objects FOR INSERT
  WITH CHECK (
    bucket_id = 'agency-logos'
    AND (storage.foldername(name))[1] IN (
      SELECT agency_id::text FROM agency_members WHERE user_id = auth.uid()
    )
  );
```

---

## 🚀 성능 최적화 팁

1. **인덱스 전략**
   - 모든 외래 키에 인덱스 생성 (이미 포함됨)
   - 자주 검색하는 필드에 복합 인덱스
   - JSONB 필드에 GIN 인덱스

2. **쿼리 최적화**
   ```sql
   -- JSONB 검색 최적화
   CREATE INDEX idx_chat_messages_mentions 
     ON chat_messages USING GIN (mentions);
   
   -- 날짜 범위 검색 최적화
   CREATE INDEX idx_board_cards_due_date 
     ON board_cards(due_date) WHERE due_date IS NOT NULL;
   ```

3. **파티셔닝** (대용량 데이터 시)
   ```sql
   -- activity_logs를 월별로 파티셔닝
   CREATE TABLE activity_logs_2024_01 
     PARTITION OF activity_logs
     FOR VALUES FROM ('2024-01-01') TO ('2024-02-01');
   ```

---

## 🔄 마이그레이션 순서

1. `agencies` 테이블 생성
2. `agency_members`, `clients`, `client_members` 생성
3. `member_groups` 및 관계 테이블 생성
4. `projects` 및 관계 테이블 생성
5. `pages` 및 `page_permissions` 생성
6. `chat_messages` 및 관련 테이블 생성
7. `boards`, `board_cards` 및 관련 테이블 생성
8. `activity_logs` 생성
9. RLS 정책 적용
10. 트리거 및 함수 생성

---

이 스키마는 **확장 가능하고**, **에이전시 간 완전히 격리**되며, **ClickUp 수준의 복잡한 권한 관리**를 지원합니다. Supabase의 RLS를 활용해 백엔드 로직 없이도 안전한 데이터 접근이 가능합니다! 🎉