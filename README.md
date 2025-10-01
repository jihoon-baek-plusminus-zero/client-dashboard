# Client Dashboard - Plus Minus Zero

Plus Minus Zero의 클라이언트 대시보드를 위한 데스크톱 애플리케이션입니다.

## 🚀 시작하기

### 필수 요구사항
- Node.js 18 이상
- npm 또는 yarn

### 설치

```bash
npm install
```

### 개발 모드 실행

```bash
npm start
```

## 📦 빌드

### macOS 빌드
```bash
npm run build:mac
```

### Windows 빌드
```bash
npm run build:win
```

### 전체 플랫폼 빌드
```bash
npm run build:all
```

빌드된 파일은 `dist/` 폴더에 생성됩니다.

## ✨ 주요 기능

- ✅ 웹푸시 알림을 네이티브 시스템 알림으로 자동 변환
- ✅ 시스템 트레이 지원 (백그라운드 실행)
- ✅ 자동 업데이트
- ✅ 쿠키 및 세션 영구 저장
- ✅ 오프라인 에러 처리
- ✅ 외부 링크는 기본 브라우저에서 열기
- ✅ 전체화면 모드 지원
- ✅ macOS (Intel & Apple Silicon) 및 Windows 지원

## 🎨 아이콘 추가하기

앱 아이콘을 추가하려면:

1. `assets/` 폴더를 생성합니다
2. 다음 파일들을 추가합니다:
   - `icon.icns` - macOS용 (512x512 이상 권장)
   - `icon.ico` - Windows용 (256x256 이상 권장)
   - `tray.png` - 시스템 트레이용 (16x16 또는 32x32)
   - `trayTemplate.png` - macOS 트레이용 (16x16 또는 32x32, 흑백)

### 아이콘 생성 도구
- [Electron Icon Maker](https://www.electron.build/icons)
- [PNG to ICO/ICNS Online](https://convertico.com/)

## 🔄 자동 업데이트 설정

자동 업데이트를 활성화하려면 `package.json`의 `build.publish` 섹션에서 업데이트 서버 URL을 설정하세요:

```json
"publish": {
  "provider": "generic",
  "url": "https://your-update-server.com/updates"
}
```

## 🛠 기술 스택

- Electron 28
- electron-builder (빌드 및 배포)
- electron-updater (자동 업데이트)

## 📝 라이선스

MIT

## 👨‍💻 개발자

Plus Minus Zero


