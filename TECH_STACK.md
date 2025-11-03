# Tech Stack & Architecture

## 기술 스택 상세

### Frontend

#### Core Framework
- **Next.js 14.2+** (App Router)
  - Server Components 활용
  - API Routes for backend logic
  - Middleware for subdomain routing
  - Image optimization

#### Language
- **TypeScript 5.0+**
  - Strict mode
  - Type-safe API calls
  - Zod for runtime validation

#### Styling
- **Tailwind CSS 3.4+**
  - Custom design system
  - Dark mode support
  - Responsive design
  - CSS Variables for white-labeling

#### UI Components
- **Shadcn/ui**
  - Radix UI primitives
  - Customizable components
  - Accessible by default

#### State Management
- **Zustand** - Client state
- **React Query (TanStack Query)** - Server state
  - Caching
  - Optimistic updates
  - Real-time sync with Supabase

#### Form Management
- **React Hook Form** - Form state
- **Zod** - Schema validation
- Form validation with TypeScript types

#### Rich Text Editor
- **Tiptap** 또는 **Lexical**
  - 채팅 메시지 포맷팅
  - 카드 설명 마크다운
  - 멘션 기능 (@mentions)

#### Drag & Drop
- **dnd-kit**
  - 칸반 보드 카드 드래그
  - 사이드바 페이지 정렬
  - 접근성 지원

#### Date & Time
- **date-fns** - Date utilities
- **react-day-picker** - Date picker component

#### Icons
- **Lucide React** - Icon library
- Custom SVG icons for branding

---

### Backend

#### Database
- **Supabase (PostgreSQL 15+)**
  - Row Level Security (RLS)
  - Real-time subscriptions
  - PostGIS for future location features
  - JSONB for flexible data

#### Authentication
- **Supabase Auth**
  - Email/Password
  - Magic Link (선택사항)
  - OAuth providers (Google, GitHub 등)
  - JWT tokens
  - Multi-tenancy support

#### Storage
- **Supabase Storage**
  - File uploads (이미지, 첨부파일)
  - CDN-backed
  - RLS policies
  - Automatic image resizing

#### Realtime
- **Supabase Realtime**
  - WebSocket connections
  - 채팅 메시지 실시간 전송
  - 온라인 사용자 presence (선택사항)
  - 보드 카드 이동 실시간 동기화

#### API Layer
- **Next.js API Routes**
  - RESTful endpoints
  - Server actions (Next.js 14)
  - Edge runtime for performance

---

### Deployment & Infrastructure

#### Hosting
- **Vercel**
  - Edge Network
  - Automatic HTTPS
  - Preview deployments
  - Analytics

#### Database Hosting
- **Supabase Cloud**
  - Auto-scaling
  - Automatic backups
  - Point-in-time recovery

#### CDN
- **Vercel Edge Network** - Static assets
- **Supabase CDN** - Storage files

#### Domain Management
- **Vercel Domains** - Subdomain routing
- **Custom DNS** - External domain connections

---

### Development Tools

#### Package Manager
- **pnpm** (추천) 또는 **npm**

#### Code Quality
- **ESLint** - Linting
- **Prettier** - Code formatting
- **Husky** - Git hooks
- **lint-staged** - Pre-commit checks

#### Type Checking
- **TypeScript** - Static type checking
- **Zod** - Runtime validation

#### Testing (Phase 2)
- **Vitest** - Unit tests
- **Playwright** - E2E tests
- **Testing Library** - Component tests

#### Database Migrations
- **Supabase CLI** - Schema migrations
- **SQL migration files** - Version control

---

## 아키텍처 설계

### 도메인 아키텍처

```
┌─────────────────────────────────────────────────────────────┐
│                     client-dashboard.com                     │
│                    (마케팅 랜딩 페이지)                        │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                 app.client-dashboard.com                     │
│          (로그인/가입/워크스페이스 생성 페이지)                  │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
        ┌─────────────────────┴─────────────────────┐
        │                                           │
        ▼                                           ▼
┌──────────────────────┐                 ┌──────────────────────┐
│ acme.client-dash...  │                 │ stellar.client-da... │
│  (에이전시 워크스페이스)  │                 │  (에이전시 워크스페이스)  │
└──────────────────────┘                 └──────────────────────┘
        │                                           │
        │ DNS CNAME                                 │ DNS CNAME
        ▼                                           ▼
┌──────────────────────┐                 ┌──────────────────────┐
│ dashboard.acme.com   │                 │ portal.stellar.io    │
│  (커스텀 도메인)        │                 │  (커스텀 도메인)        │
└──────────────────────┘                 └──────────────────────┘
```

### Next.js Middleware 서브도메인 라우팅

```typescript
// middleware.ts
import { NextResponse } from 'next/server'
import type { NextRequest } from 'next/server'

export function middleware(request: NextRequest) {
  const hostname = request.headers.get('host') || ''
  const url = request.nextUrl

  // 메인 도메인
  if (hostname === 'client-dashboard.com') {
    // 마케팅 사이트로 라우팅
    url.pathname = `/marketing${url.pathname}`
    return NextResponse.rewrite(url)
  }

  // 앱 도메인
  if (hostname === 'app.client-dashboard.com') {
    // 앱 페이지로 라우팅
    url.pathname = `/app${url.pathname}`
    return NextResponse.rewrite(url)
  }

  // 서브도메인 (에이전시 워크스페이스)
  const subdomain = hostname.split('.')[0]
  if (subdomain && subdomain !== 'app' && subdomain !== 'www') {
    // 에이전시 워크스페이스로 라우팅
    url.pathname = `/workspace/${subdomain}${url.pathname}`
    return NextResponse.rewrite(url)
  }

  // 커스텀 도메인 처리
  // DB에서 커스텀 도메인 조회 필요

  return NextResponse.next()
}

export const config = {
  matcher: [
    '/((?!api|_next/static|_next/image|favicon.ico).*)',
  ],
}
```

---

### 폴더 구조

```
client-dashboard/
├── .env.local                    # 환경 변수
├── .env.example                  # 환경 변수 예시
├── next.config.js                # Next.js 설정
├── tailwind.config.ts            # Tailwind 설정
├── tsconfig.json                 # TypeScript 설정
├── package.json
├── pnpm-lock.yaml
│
├── supabase/                     # Supabase 설정
│   ├── migrations/               # SQL 마이그레이션
│   │   ├── 001_initial_schema.sql
│   │   ├── 002_add_rls_policies.sql
│   │   └── ...
│   ├── functions/                # Edge Functions (선택사항)
│   └── config.toml               # Supabase 설정
│
├── public/                       # 정적 파일
│   ├── fonts/
│   ├── images/
│   └── favicon.ico
│
├── src/
│   ├── app/                      # Next.js App Router
│   │   ├── layout.tsx            # Root layout
│   │   ├── page.tsx              # Root page (redirect)
│   │   │
│   │   ├── (marketing)/          # 마케팅 사이트 그룹
│   │   │   ├── layout.tsx
│   │   │   ├── page.tsx          # client-dashboard.com
│   │   │   ├── features/
│   │   │   ├── pricing/
│   │   │   └── contact/
│   │   │
│   │   ├── (app)/                # 앱 그룹
│   │   │   ├── layout.tsx
│   │   │   ├── login/            # app.client-dashboard.com/login
│   │   │   ├── signup/           # app.client-dashboard.com/signup
│   │   │   ├── onboarding/       # 워크스페이스 생성
│   │   │   └── workspaces/       # 워크스페이스 목록
│   │   │
│   │   ├── (workspace)/          # 워크스페이스 그룹
│   │   │   ├── [subdomain]/      # 동적 서브도메인
│   │   │   │   ├── layout.tsx    # 워크스페이스 레이아웃
│   │   │   │   ├── page.tsx      # 대시보드 홈
│   │   │   │   │
│   │   │   │   ├── pages/        # 페이지 시스템
│   │   │   │   │   ├── [pageId]/
│   │   │   │   │   │   ├── page.tsx
│   │   │   │   │   │   └── loading.tsx
│   │   │   │   │
│   │   │   │   ├── projects/     # 프로젝트 관리
│   │   │   │   │   ├── page.tsx
│   │   │   │   │   └── [projectId]/
│   │   │   │   │
│   │   │   │   ├── clients/      # 클라이언트 관리
│   │   │   │   │   ├── page.tsx
│   │   │   │   │   └── [clientId]/
│   │   │   │   │
│   │   │   │   ├── members/      # 멤버 관리
│   │   │   │   │   └── page.tsx
│   │   │   │   │
│   │   │   │   └── settings/     # 워크스페이스 설정
│   │   │   │       ├── page.tsx
│   │   │   │       ├── branding/
│   │   │   │       ├── domain/
│   │   │   │       ├── billing/
│   │   │   │       └── general/
│   │   │
│   │   └── api/                  # API Routes
│   │       ├── auth/
│   │       ├── webhooks/
│   │       └── upload/
│   │
│   ├── components/               # React 컴포넌트
│   │   ├── ui/                   # Shadcn/ui 컴포넌트
│   │   │   ├── button.tsx
│   │   │   ├── input.tsx
│   │   │   ├── dialog.tsx
│   │   │   └── ...
│   │   │
│   │   ├── layout/               # 레이아웃 컴포넌트
│   │   │   ├── sidebar.tsx
│   │   │   ├── navbar.tsx
│   │   │   ├── page-header.tsx
│   │   │   └── workspace-layout.tsx
│   │   │
│   │   ├── pages/                # 페이지 타입별 컴포넌트
│   │   │   ├── chat/
│   │   │   │   ├── chat-message.tsx
│   │   │   │   ├── chat-input.tsx
│   │   │   │   ├── message-thread.tsx
│   │   │   │   └── mention-autocomplete.tsx
│   │   │   ├── board/
│   │   │   │   ├── kanban-board.tsx
│   │   │   │   ├── board-column.tsx
│   │   │   │   ├── board-card.tsx
│   │   │   │   └── card-detail-modal.tsx
│   │   │   ├── folder/
│   │   │   │   └── folder-tree.tsx
│   │   │   └── embed/
│   │   │       └── embed-viewer.tsx
│   │   │
│   │   ├── projects/             # 프로젝트 컴포넌트
│   │   │   ├── project-card.tsx
│   │   │   └── project-form.tsx
│   │   │
│   │   ├── clients/              # 클라이언트 컴포넌트
│   │   │   ├── client-card.tsx
│   │   │   └── client-form.tsx
│   │   │
│   │   ├── members/              # 멤버 컴포넌트
│   │   │   ├── member-list.tsx
│   │   │   ├── member-invite.tsx
│   │   │   └── role-selector.tsx
│   │   │
│   │   └── providers/            # Context Providers
│   │       ├── theme-provider.tsx
│   │       ├── query-provider.tsx
│   │       └── auth-provider.tsx
│   │
│   ├── lib/                      # 유틸리티 & 헬퍼
│   │   ├── supabase/
│   │   │   ├── client.ts         # Supabase 클라이언트
│   │   │   ├── server.ts         # 서버 컴포넌트용
│   │   │   ├── middleware.ts     # 미들웨어용
│   │   │   └── types.ts          # DB 타입 정의
│   │   │
│   │   ├── utils.ts              # 공통 유틸리티
│   │   ├── constants.ts          # 상수
│   │   └── cn.ts                 # className 유틸리티
│   │
│   ├── hooks/                    # Custom React Hooks
│   │   ├── use-auth.ts
│   │   ├── use-workspace.ts
│   │   ├── use-pages.ts
│   │   ├── use-realtime.ts
│   │   └── use-upload.ts
│   │
│   ├── store/                    # Zustand 스토어
│   │   ├── workspace-store.ts
│   │   ├── sidebar-store.ts
│   │   └── theme-store.ts
│   │
│   ├── types/                    # TypeScript 타입
│   │   ├── database.ts           # Supabase 생성 타입
│   │   ├── entities.ts           # 도메인 엔티티
│   │   └── api.ts                # API 응답 타입
│   │
│   ├── schemas/                  # Zod 스키마
│   │   ├── auth.ts
│   │   ├── workspace.ts
│   │   ├── page.ts
│   │   └── board.ts
│   │
│   └── styles/
│       ├── globals.css           # 전역 스타일
│       └── themes/               # 화이트라벨 테마
│           └── default.css
│
├── docs/                         # 문서
│   ├── PROJECT_REQUIREMENTS.md
│   ├── TECH_STACK.md
│   ├── API.md
│   └── DEPLOYMENT.md
│
└── scripts/                      # 유틸리티 스크립트
    ├── generate-types.ts         # Supabase 타입 생성
    └── seed-dev.ts               # 개발 데이터 시드
```

---

### 데이터 플로우

#### 1. 인증 플로우
```
User → Login Form → Supabase Auth → JWT Token → Middleware → Protected Route
```

#### 2. 서브도메인 라우팅 플로우
```
Request → Middleware →
  ├─ Extract subdomain
  ├─ Query agency from DB
  ├─ Check user membership
  └─ Rewrite to workspace route
```

#### 3. 실시간 채팅 플로우
```
User Types Message →
  ├─ Optimistic UI Update (Zustand)
  ├─ API: Insert to DB
  └─ Supabase Realtime →
      └─ All Connected Clients Receive Message
```

#### 4. 페이지 권한 체크 플로우
```
Page Request →
  ├─ Server Component
  ├─ Query page with RLS
  ├─ Check user role (Owner/Editor/Viewer)
  └─ Render appropriate UI
```

---

### 보안 고려사항

#### Row Level Security (RLS)
- 모든 테이블에 RLS 활성화
- 에이전시 간 데이터 격리
- 사용자별 페이지 권한 체크

#### JWT & Session
- httpOnly cookies for tokens
- Secure flag in production
- CSRF protection

#### API Security
- Rate limiting (Vercel Edge)
- Input validation (Zod)
- SQL injection prevention (Supabase parameterized queries)

#### File Upload
- File type validation
- Size limits
- Virus scanning (선택사항)
- Signed URLs for private files

---

### 성능 최적화

#### Frontend
- Server Components for static content
- Client Components only when needed
- Image optimization with next/image
- Code splitting with dynamic imports
- Prefetching with next/link

#### Database
- Proper indexing (FK, commonly queried fields)
- JSONB GIN indexes for flexible queries
- Connection pooling (Supabase built-in)
- Query optimization with EXPLAIN ANALYZE

#### Caching
- React Query for server state caching
- Vercel Edge caching for static assets
- Supabase CDN for storage files
- Incremental Static Regeneration (ISR) where applicable

#### Realtime
- Selective channel subscriptions
- Presence throttling
- Message batching for high-frequency updates

---

## 환경 변수 구조

```bash
# .env.local 예시

# Supabase
NEXT_PUBLIC_SUPABASE_URL=https://xxx.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=eyJxxx...
SUPABASE_SERVICE_ROLE_KEY=eyJxxx...

# App Config
NEXT_PUBLIC_APP_URL=https://app.client-dashboard.com
NEXT_PUBLIC_BASE_DOMAIN=client-dashboard.com

# Storage
NEXT_PUBLIC_STORAGE_BUCKET=attachments

# Feature Flags (선택사항)
NEXT_PUBLIC_ENABLE_OAUTH=true
NEXT_PUBLIC_ENABLE_CUSTOM_DOMAINS=true

# Analytics (선택사항)
NEXT_PUBLIC_GA_MEASUREMENT_ID=G-xxx
```

---

## 다음 단계

1. ✅ 프로젝트 요구사항 정의
2. ✅ 기술 스택 및 아키텍처 설계
3. ⏳ Next.js 프로젝트 초기화
4. ⏳ Supabase 프로젝트 생성 및 스키마 마이그레이션
5. ⏳ 기본 레이아웃 및 라우팅 구현
6. ⏳ 인증 시스템 구현
7. ⏳ 화이트라벨 시스템 구현
