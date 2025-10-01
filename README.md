# Client Dashboard - Plus Minus Zero

Plus Minus Zero의 클라이언트 대시보드를 위한 데스크톱 애플리케이션입니다.

## 📥 다운로드 및 설치

### macOS 사용자

**⚠️ 중요: macOS 보안 경고 해결 방법**

GitHub에서 다운로드한 앱을 처음 실행할 때 "손상되었기 때문에 열 수 없습니다" 경고가 나타날 수 있습니다. 이는 앱이 Apple 서명이 없기 때문입니다.

**해결 방법 (시스템 설정 사용)**

1. **DMG 파일 마운트**
   - 다운로드한 `.dmg` 파일을 더블클릭하여 마운트

2. **앱을 Applications 폴더로 이동**
   - 앱을 드래그하여 Applications 폴더에 복사

3. **오른쪽 클릭으로 열기** ⭐️ (중요!)
   - Finder에서 **Applications** 폴더 열기
   - "Client Dashboard - Plus Minus Zero" 앱을 찾기
   - **오른쪽 클릭** (또는 Control + 클릭) → **"열기"** 선택
   - 경고창이 나타나면 **"열기"** 버튼 클릭

4. **이후부터는 일반적으로 실행 가능**
   - 처음 한 번만 이 과정을 거치면 됩니다
   - 이후에는 더블클릭으로 실행 가능합니다

**대체 방법 (터미널 사용)**
```bash
# 설치된 앱의 격리 속성 제거
xattr -cr /Applications/Client\ Dashboard\ -\ Plus\ Minus\ Zero.app
```

### Windows 사용자

`.exe` 파일을 다운로드하여 실행하면 됩니다.

---

## 🚀 개발자 가이드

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


