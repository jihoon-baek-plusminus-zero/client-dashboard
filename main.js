const { app, BrowserWindow, Tray, Menu, shell, Notification } = require('electron');
const { autoUpdater } = require('electron-updater');
const path = require('path');

let mainWindow;
let tray;
let isQuitting = false;

// 앱이 준비되기 전에 성능 최적화 설정
app.commandLine.appendSwitch('enable-features', 'NotificationTriggers');

// 성능 최적화 플래그
app.commandLine.appendSwitch('enable-gpu-rasterization');
app.commandLine.appendSwitch('enable-zero-copy');
app.commandLine.appendSwitch('disable-gpu-driver-bug-workarounds');
app.commandLine.appendSwitch('enable-accelerated-2d-canvas');
app.commandLine.appendSwitch('num-raster-threads', '4');

// Hardware Acceleration 강제 활성화 (macOS/Windows)
if (process.platform === 'darwin' || process.platform === 'win32') {
  app.commandLine.appendSwitch('ignore-gpu-blacklist');
}

function createWindow() {
  const windowOptions = {
    width: 1280,
    height: 800,
    title: 'Plus Minus Zero',
    backgroundColor: '#F8F6F4', // 배경색: 연한 베이지
    autoHideMenuBar: true, // 메뉴바 숨김 (Windows/Linux)
    webPreferences: {
      nodeIntegration: false,
      contextIsolation: true,
      preload: path.join(__dirname, 'preload.js'),
      partition: 'persist:main', // 쿠키 영구 저장
      enableRemoteModule: false,
      webSecurity: true, // 보안 유지
      allowRunningInsecureContent: false,
      // 성능 최적화
      backgroundThrottling: false, // 백그라운드에서도 성능 유지
      enableWebSQL: false, // 사용하지 않는 기능 비활성화
      spellcheck: false // 맞춤법 검사 비활성화로 성능 향상
    },
    show: false // 준비될 때까지 숨김
  };

  // 플랫폼별 타이틀바 설정
  if (process.platform === 'darwin') {
    // macOS: 타이틀바 숨기고 트래픽 라이트만 표시
    windowOptions.titleBarStyle = 'hiddenInset';
  }
  // Windows는 기본 타이틀바 사용

  mainWindow = new BrowserWindow(windowOptions);

  // CORS 우회를 위한 세션 설정
  const session = mainWindow.webContents.session;
  
  // Service Worker 캐시 클리어 (개발 모드이고 명시적으로 요청할 때만)
  // 프로덕션에서는 캐시를 유지하여 성능 향상
  if (!app.isPackaged && process.env.CLEAR_CACHE === 'true') {
    session.clearStorageData({
      storages: ['serviceworkers', 'cachestorage']
    }).catch(err => {
      console.log('캐시 클리어 실패 (무시 가능):', err);
    });
  }
  
  // CORS 헤더 처리 - 특정 도메인만 필터링하여 성능 최적화
  const corsTargetDomains = ['k.assets-edge.com', 'api-iam.intercom.io'];
  
  session.webRequest.onBeforeSendHeaders({ urls: ['*://*/*'] }, (details, callback) => {
    // CORS가 필요한 도메인만 처리
    const needsCors = corsTargetDomains.some(domain => details.url.includes(domain));
    
    if (needsCors) {
      const requestHeaders = { ...details.requestHeaders };
      
      // Origin 헤더가 없으면 추가
      if (!requestHeaders['Origin'] && !requestHeaders['origin']) {
        requestHeaders['Origin'] = 'https://client.plusminus-zero.studio';
      }
      
      callback({ requestHeaders });
    } else {
      callback({ requestHeaders: details.requestHeaders });
    }
  });

  session.webRequest.onHeadersReceived({ urls: ['*://*/*'] }, (details, callback) => {
    // CORS가 필요한 도메인만 처리
    const needsCors = corsTargetDomains.some(domain => details.url.includes(domain));
    
    if (needsCors) {
      const responseHeaders = { ...details.responseHeaders };
      
      // 기존 CORS 헤더 삭제 (중복 방지)
      delete responseHeaders['access-control-allow-origin'];
      delete responseHeaders['Access-Control-Allow-Origin'];
      delete responseHeaders['access-control-allow-methods'];
      delete responseHeaders['Access-Control-Allow-Methods'];
      delete responseHeaders['access-control-allow-headers'];
      delete responseHeaders['Access-Control-Allow-Headers'];
      delete responseHeaders['access-control-allow-credentials'];
      delete responseHeaders['Access-Control-Allow-Credentials'];
      
      // 새로운 CORS 헤더 설정
      responseHeaders['Access-Control-Allow-Origin'] = ['https://client.plusminus-zero.studio'];
      responseHeaders['Access-Control-Allow-Methods'] = ['GET, POST, PUT, DELETE, OPTIONS'];
      responseHeaders['Access-Control-Allow-Headers'] = ['*'];
      responseHeaders['Access-Control-Allow-Credentials'] = ['true'];
      
      callback({ responseHeaders });
    } else {
      callback({ responseHeaders: details.responseHeaders });
    }
  });

  // 웹사이트 로드
  mainWindow.loadURL('https://client.plusminus-zero.studio');

  // 창이 준비되면 보여주기
  mainWindow.once('ready-to-show', () => {
    mainWindow.show();
  });

  // 타이틀 고정 - 페이지가 바뀌어도 "Plus Minus Zero" 유지
  mainWindow.on('page-title-updated', (event) => {
    event.preventDefault();
  });

  // 오프라인/에러 처리
  mainWindow.webContents.on('did-fail-load', (event, errorCode, errorDescription, validatedURL) => {
    if (errorCode === -106 || errorCode === -105 || errorCode === -3) {
      mainWindow.loadFile('offline.html');
    }
  });

  // 새 창 열기 처리 - 내부 도메인은 허용, 외부는 브라우저로
  mainWindow.webContents.setWindowOpenHandler(({ url }) => {
    const allowedDomains = ['client.plusminus-zero.studio', 'app.kitchen.co'];
    const isInternalLink = allowedDomains.some(domain => url.includes(domain));
    
    if (isInternalLink) {
      // 내부 링크는 앱 내에서 열기
      return { action: 'allow' };
    } else if (url.startsWith('http://') || url.startsWith('https://')) {
      // 외부 링크는 기본 브라우저로
      shell.openExternal(url);
      return { action: 'deny' };
    }
    
    return { action: 'allow' };
  });

  mainWindow.webContents.on('will-navigate', (event, url) => {
    const currentURL = mainWindow.webContents.getURL();
    const allowedDomains = ['client.plusminus-zero.studio', 'app.kitchen.co'];
    
    // 허용된 도메인이 아닌 외부 링크는 기본 브라우저로
    const isAllowedDomain = allowedDomains.some(domain => url.includes(domain));
    if (!isAllowedDomain && url.startsWith('http')) {
      event.preventDefault();
      shell.openExternal(url);
    }
  });

  // 개발자 도구는 Cmd+Option+I (Mac) 또는 Ctrl+Shift+I (Win)로 수동 열기
  // 성능 향상을 위해 자동으로 열지 않음
  mainWindow.webContents.on('before-input-event', (event, input) => {
    if (!app.isPackaged) {
      // Mac: Cmd+Option+I
      if (input.meta && input.alt && input.key.toLowerCase() === 'i') {
        mainWindow.webContents.toggleDevTools();
      }
      // Windows/Linux: Ctrl+Shift+I
      if (input.control && input.shift && input.key.toLowerCase() === 'i') {
        mainWindow.webContents.toggleDevTools();
      }
    }
  });

  // 창 닫기 이벤트 처리
  mainWindow.on('close', (event) => {
    // macOS에서만 트레이로 보냄, Windows는 바로 종료
    if (process.platform === 'darwin' && !isQuitting) {
      event.preventDefault();
      mainWindow.hide();
      app.dock.hide();
      return false;
    }
    // Windows/Linux는 창 닫으면 바로 종료
  });

  mainWindow.on('closed', () => {
    mainWindow = null;
  });
}

function createTray() {
  // 시스템 트레이 아이콘 (기본 템플릿 사용, 나중에 커스텀 아이콘으로 교체)
  const iconPath = process.platform === 'darwin' 
    ? path.join(__dirname, 'assets', 'trayTemplate.png')
    : path.join(__dirname, 'assets', 'tray.png');
  
  // 아이콘이 없으면 네이티브 이미지 사용
  tray = new Tray(
    require('electron').nativeImage.createEmpty()
  );

  const contextMenu = Menu.buildFromTemplate([
    {
      label: '열기',
      click: () => {
        mainWindow.show();
        if (process.platform === 'darwin') {
          app.dock.show();
        }
      }
    },
    {
      label: '새로고침',
      click: () => {
        mainWindow.reload();
      }
    },
    { type: 'separator' },
    {
      label: '종료',
      click: () => {
        isQuitting = true;
        app.quit();
      }
    }
  ]);

  tray.setToolTip('Client Dashboard - Plus Minus Zero');
  tray.setContextMenu(contextMenu);

  // 트레이 아이콘 클릭 시 창 보이기
  tray.on('click', () => {
    if (mainWindow.isVisible()) {
      mainWindow.hide();
      if (process.platform === 'darwin') {
        app.dock.hide();
      }
    } else {
      mainWindow.show();
      if (process.platform === 'darwin') {
        app.dock.show();
      }
    }
  });
}

// 자동 업데이트 설정
function setupAutoUpdater() {
  autoUpdater.checkForUpdatesAndNotify();

  autoUpdater.on('update-available', () => {
    if (Notification.isSupported()) {
      new Notification({
        title: '업데이트 사용 가능',
        body: '새로운 버전을 다운로드하고 있습니다.'
      }).show();
    }
  });

  autoUpdater.on('update-downloaded', () => {
    if (Notification.isSupported()) {
      const notification = new Notification({
        title: '업데이트 준비 완료',
        body: '재시작하여 업데이트를 적용하시겠습니까?'
      });
      
      notification.on('click', () => {
        autoUpdater.quitAndInstall();
      });
      
      notification.show();
    }
  });

  // 주기적으로 업데이트 확인 (1시간마다)
  setInterval(() => {
    autoUpdater.checkForUpdatesAndNotify();
  }, 3600000);
}

// 앱이 준비되면 실행
app.whenReady().then(() => {
  createWindow();
  createTray();
  
  // 패키징된 앱에서만 자동 업데이트 확인
  if (app.isPackaged) {
    setupAutoUpdater();
  }

  app.on('activate', () => {
    if (BrowserWindow.getAllWindows().length === 0) {
      createWindow();
    } else {
      mainWindow.show();
      if (process.platform === 'darwin') {
        app.dock.show();
      }
    }
  });
});

// macOS가 아닌 경우 모든 창이 닫히면 앱 종료
app.on('window-all-closed', () => {
  if (process.platform !== 'darwin') {
    app.quit();
  }
});

app.on('before-quit', () => {
  isQuitting = true;
});

// 앱 종료 전 정리
app.on('will-quit', () => {
  if (tray) {
    tray.destroy();
  }
});

