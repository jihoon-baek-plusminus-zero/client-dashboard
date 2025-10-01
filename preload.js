const { contextBridge } = require('electron');

// 보안을 위한 preload 스크립트
// 필요한 경우 웹 페이지와 메인 프로세스 간 통신을 위한 API를 여기에 추가

const platform = process.platform;

contextBridge.exposeInMainWorld('electronAPI', {
  platform: platform
});

// dragEvent 폴리필 - 웹사이트가 사용하는 전역 변수 제공
window.addEventListener('DOMContentLoaded', () => {
  // dragEvent가 정의되지 않은 경우를 대비한 폴리필
  if (typeof window.dragEvent === 'undefined') {
    window.dragEvent = null;
  }
  
  // 드래그 이벤트 리스너 추가
  document.addEventListener('dragstart', (e) => {
    window.dragEvent = e;
  });
  
  document.addEventListener('dragend', (e) => {
    window.dragEvent = null;
  });
  
  document.addEventListener('drag', (e) => {
    window.dragEvent = e;
  });
  
  // macOS 타이틀바 영역을 위한 스타일 주입
  if (platform === 'darwin') {
    // Pretendard 웹 폰트 로드
    const fontLink = document.createElement('link');
    fontLink.rel = 'stylesheet';
    fontLink.href = 'https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/static/pretendard.min.css';
    document.head.appendChild(fontLink);
    
    const style = document.createElement('style');
    style.textContent = `
      /* body에 상단 여백 추가 - 웹 콘텐츠가 타이틀바 아래에서 시작 */
      body {
        padding-top: 35px !important;
      }
      
      /* 드래그 가능한 타이틀바 영역 */
      #electron-drag-area {
        position: fixed !important;
        top: 0 !important;
        left: 0 !important;
        right: 40px !important;
        width: calc(100% - 40px) !important;
        height: 35px !important;
        background-color: #F8F6F4 !important;
        z-index: 2147483647 !important;
        -webkit-user-select: none !important;
        user-select: none !important;
        -webkit-app-region: drag !important;
        pointer-events: auto !important;
        display: flex !important;
        align-items: center !important;
        justify-content: center !important;
      }
      
      /* 타이틀바 텍스트 */
      #electron-titlebar-text {
        color: #ff2200 !important;
        font-size: 21px !important;
        pointer-events: none !important;
        user-select: none !important;
        -webkit-user-select: none !important;
        display: flex !important;
        align-items: center !important;
        gap: 4px !important;
      }
      
      /* Plus Minus 부분 */
      .titlebar-pretendard {
        font-family: 'Pretendard', -apple-system, sans-serif !important;
        font-weight: 200 !important;
        font-style: normal !important;
      }
      
      /* (Zero) 부분 */
      .titlebar-bodoni {
        font-family: 'Bodoni 72 Book', 'Bodoni 72', serif !important;
        font-style: italic !important;
      }
    `;
    document.head.appendChild(style);
    
    // 드래그 가능한 영역을 DOM에 추가
    const addDragArea = () => {
      try {
        if (!document.body) {
          console.log('document.body not ready yet');
          return;
        }
        
        const existingDragArea = document.getElementById('electron-drag-area');
        if (existingDragArea) {
          existingDragArea.remove();
        }
        
        const dragArea = document.createElement('div');
        dragArea.id = 'electron-drag-area';
        
        // 텍스트 컨테이너 추가
        const textContainer = document.createElement('div');
        textContainer.id = 'electron-titlebar-text';
        
        // "Plus Minus" 부분 (Pretendard Extra Light)
        const plusMinusSpan = document.createElement('span');
        plusMinusSpan.className = 'titlebar-pretendard';
        plusMinusSpan.textContent = 'Plus Minus ';
        
        // "(Zero)" 부분 (Bodoni 72 Book Italic)
        const zeroSpan = document.createElement('span');
        zeroSpan.className = 'titlebar-bodoni';
        zeroSpan.textContent = '(Zero)';
        
        textContainer.appendChild(plusMinusSpan);
        textContainer.appendChild(zeroSpan);
        dragArea.appendChild(textContainer);
        
        document.body.appendChild(dragArea);
        console.log('Drag area added successfully');
      } catch (error) {
        console.error('Error in addDragArea:', error);
      }
    };
    
    // 여러 시점에서 재추가
    setTimeout(() => addDragArea(), 100);
    setTimeout(() => addDragArea(), 500);
    setTimeout(() => addDragArea(), 1000);
    setTimeout(() => addDragArea(), 2000);
    
    // 페이지 로드 완료 후에도 추가
    window.addEventListener('load', () => {
      addDragArea();
      setTimeout(() => addDragArea(), 500);
    });
  }
});

