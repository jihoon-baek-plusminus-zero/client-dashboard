# Client Dashboard

ClickUp 수준의 클라이언트 협업 대시보드 플랫폼

## 프로젝트 개요

에이전시가 클라이언트와 프로젝트를 관리할 수 있는 화이트라벨 SaaS 플랫폼입니다.

## 주요 기능

- **White Labeling**: 각 에이전시가 로고, 색상, 도메인을 커스터마이징
- **멀티 테넌시**: 서브도메인 기반 워크스페이스 격리
- **페이지 시스템**: 폴더, 채팅, 보드, 임베드
- **실시간 협업**: Supabase Realtime을 활용한 실시간 채팅
- **권한 관리**: 5단계 에이전시 멤버 권한 + 페이지별 권한

## 기술 스택

- **Frontend**: Next.js 14, TypeScript, Tailwind CSS, Shadcn/ui
- **Backend**: Supabase (PostgreSQL, Auth, Storage, Realtime)
- **Deployment**: Vercel

## 시작하기

### 1. 저장소 클론

```bash
git clone https://github.com/your-username/client-dashboard.git
cd client-dashboard
```

### 2. 의존성 설치

```bash
npm install
# or
pnpm install
# or
yarn install
```

### 3. 환경 변수 설정

`.env.local` 파일을 생성하고 Supabase 프로젝트 정보를 입력하세요:

```bash
cp .env.example .env.local
```

다음 값들을 업데이트하세요:
- `NEXT_PUBLIC_SUPABASE_URL`
- `NEXT_PUBLIC_SUPABASE_ANON_KEY`
- `SUPABASE_SERVICE_ROLE_KEY`

### 4. Supabase 프로젝트 설정

#### 4.1 Supabase 프로젝트 생성

1. [Supabase](https://supabase.com)에서 새 프로젝트 생성
2. 프로젝트 URL과 API 키를 `.env.local`에 추가

#### 4.2 데이터베이스 마이그레이션 실행

Supabase 대시보드의 SQL Editor에서 `supabase_sql/` 폴더의 SQL 파일을 순서대로 실행하세요:

1. Supabase 대시보드 → SQL Editor 열기
2. `supabase_sql/11_03_00:00:00_initial_schema.sql` 파일 내용 복사
3. SQL Editor에 붙여넣기 후 실행

또는 Supabase CLI 사용:

```bash
# Supabase CLI 설치 (아직 설치하지 않은 경우)
npm install -g supabase

# Supabase 프로젝트 링크
supabase link --project-ref your-project-ref

# SQL 파일 직접 실행
supabase db execute --file supabase_sql/11_03_00:00:00_initial_schema.sql
```

### 5. 개발 서버 실행

```bash
npm run dev
# or
pnpm dev
# or
yarn dev
```

브라우저에서 [http://localhost:3000](http://localhost:3000)을 열어 확인하세요.

## 도메인 구조

### 로컬 개발

- `http://localhost:3000` - 앱 홈 (로그인/가입)
- `http://app.localhost:3000` - 앱 페이지
- `http://acme.localhost:3000` - 에이전시 워크스페이스 (예시)

### 프로덕션

- `client-dashboard.com` - 마케팅 랜딩 페이지
- `app.client-dashboard.com` - 로그인/가입/워크스페이스 생성
- `{subdomain}.client-dashboard.com` - 에이전시 워크스페이스
- `custom-domain.com` - 커스텀 도메인 (DNS 연결)

## 프로젝트 구조

```
client-dashboard/
├── app/                      # Next.js App Router
│   ├── (marketing)/          # 마케팅 사이트
│   ├── (app)/                # 앱 페이지 (로그인/가입)
│   ├── (workspace)/          # 워크스페이스
│   └── api/                  # API Routes
├── components/               # React 컴포넌트
│   ├── ui/                   # Shadcn/ui 컴포넌트
│   ├── layout/               # 레이아웃 컴포넌트
│   └── pages/                # 페이지 타입별 컴포넌트
├── lib/                      # 유틸리티 & 헬퍼
├── hooks/                    # Custom React Hooks
├── store/                    # Zustand 스토어
├── types/                    # TypeScript 타입
├── schemas/                  # Zod 스키마
├── styles/                   # 전역 스타일
├── supabase_sql/             # Supabase SQL 마이그레이션 파일
└── public/                   # 정적 파일
```

## Supabase SQL 파일 관리

### 파일 명명 규칙

모든 Supabase SQL 파일은 `supabase_sql/` 폴더에 저장되며, 다음 규칙을 따릅니다:

```
MM_DD_HH:MM:SS_title.sql
```

- **MM**: 월 (01-12)
- **DD**: 일 (01-31)
- **HH:MM:SS**: 시:분:초 (24시간 형식)
- **title**: 변경 내용을 설명하는 제목 (snake_case)

### 예시

```
supabase_sql/
├── 11_03_00:00:00_initial_schema.sql
├── 11_03_14:30:00_add_rls_policies.sql
├── 11_04_09:15:30_add_notifications_table.sql
└── 11_05_16:45:00_update_board_columns.sql
```

### SQL 파일 작성 가이드

1. **헤더 주석 포함**
   ```sql
   -- ================================================
   -- Title: [변경 내용]
   -- Created: [날짜]
   -- Description: [상세 설명]
   -- ================================================
   ```

2. **롤백 가능성 고려**
   - 가능한 경우 `IF NOT EXISTS` 또는 `IF EXISTS` 사용
   - 파괴적인 변경 전에 백업 권장

3. **테스트 후 커밋**
   - 로컬 Supabase 환경에서 먼저 테스트
   - 프로덕션 적용 전 스테이징 환경 검증

### SQL 파일 실행 순서

파일명의 타임스탬프 순서대로 실행하세요. 각 SQL 파일은 이전 파일이 성공적으로 실행되었다고 가정합니다.

## 문서

- [프로젝트 요구사항](./PROJECT_REQUIREMENTS.md)
- [기술 스택 & 아키텍처](./TECH_STACK.md)
- [데이터베이스 스키마](./introduction.md)

## 개발 로드맵

### Phase 1: 기본 인프라 ✅
- [x] Next.js 프로젝트 설정
- [x] 도메인/서브도메인 라우팅 설정
- [ ] Supabase 스키마 마이그레이션
- [ ] 인증 시스템 (로그인/가입)
- [ ] 기본 레이아웃 (사이드바, 네비게이션)

### Phase 2: 에이전시 & 멤버 관리
- [ ] 에이전시 생성 및 설정
- [ ] 화이트라벨 설정 페이지
- [ ] 멤버 초대 및 권한 관리
- [ ] 클라이언트 및 클라이언트 멤버 관리

### Phase 3: 페이지 시스템
- [ ] 폴더 계층 구조 및 사이드바
- [ ] 페이지 권한 시스템
- [ ] 채팅 페이지 (실시간)
- [ ] 보드 페이지 (칸반)
- [ ] 임베드 페이지

### Phase 4: 프로젝트 관리
- [ ] 프로젝트 생성 및 관리
- [ ] 프로젝트 ↔ 클라이언트 연결
- [ ] 프로젝트 멤버 할당

### Phase 5: 고급 기능
- [ ] 활동 로그 및 버전 히스토리
- [ ] 검색 기능
- [ ] 알림 시스템
- [ ] 커스텀 도메인 연결
- [ ] 파일 업로드 및 관리

## 스크립트

```bash
# 개발 서버 실행
npm run dev

# 프로덕션 빌드
npm run build

# 프로덕션 서버 실행
npm run start

# 린트 실행
npm run lint

# 타입 체크
npm run type-check
```

## 배포

### Vercel 배포

1. GitHub 저장소에 푸시
2. [Vercel](https://vercel.com)에서 프로젝트 import
3. 환경 변수 설정
4. 배포

### 도메인 설정

1. Vercel에서 커스텀 도메인 추가
2. DNS 레코드 설정:
   - `A` 레코드: `client-dashboard.com` → Vercel IP
   - `CNAME` 레코드: `*.client-dashboard.com` → `cname.vercel-dns.com`
   - `CNAME` 레코드: `app.client-dashboard.com` → `cname.vercel-dns.com`

## 기여

이 프로젝트는 현재 비공개 개발 중입니다.

## 라이선스

프로프라이어터리 라이선스
