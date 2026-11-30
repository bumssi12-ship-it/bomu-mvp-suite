# BOMU 5-in-1 MVP PWA 배포 및 Muse 인계 가이드 (2026-12-01)

## 1. 파일 구성
- `index.html`: 5종 수익형 앱 통합 PWA 본체 (오프라인 지원, JSON 백업/복원, CSV 내보내기, 모바일 미리보기 포함)
- `manifest.json` / `sw.js`: 스마트폰 "홈 화면에 추가" 및 오프라인 캐시용 PWA 설정
- `icon-192.png` / `icon-512.png`: PWA 및 Play Store 등록용 아이콘
- `privacy.html`: 한/일/영 개인정보처리방침 (GitHub Pages / Cloudflare Pages 배포 후 Play Console에 URL 등록)
- `deploy-windows.bat`: Windows PC 로컬 테스트 실행기 (`http://localhost:8080`)

## 2. 3분 무료 공개 배포 (스마트폰 실제 설치 테스트)
1. **Cloudflare Pages** (또는 **GitHub Pages**)에 이 폴더 전체를 업로드합니다.
   - 예: `https://<username>.github.io/bomu-mvp-suite/`
   - 정책 URL 확보: `https://<username>.github.io/bomu-mvp-suite/privacy.html`
2. 스마트폰 Chrome(Android) 또는 Safari(iOS)로 접속 → **홈 화면에 추가**를 눌러 네이티브 앱처럼 테스트합니다.

## 3. 1위 앱 선정 후 상용화(결제·OCR·스토어) 로드맵 (Muse 인계용)
- **수익화·결제**: RevenueCat SDK(Android Play Billing + iOS StoreKit 2 통합) + 14일 무료 체험 후 하드 페이월 적용.
- **Play Console 체크포인트**:
  - 개인 개발자 계정(`햄스터 봄봄`)은 프로덕션 출시 전 **12명·14일 연속 비공개 테스트** 필수.
  - 2026-11-26 **비판매자(Non-trader)** 선언 상태이므로, 인앱결제(Pro) 추가 시 배포 국가에서 EEA·영국을 제외하거나 판매자 상태로 전환 필요.
- **실전 OCR 연동 (SafeBite JP / TaxSnap JP)**:
  - 브라우저 프로토타입의 사진 첨부 영역에 Google ML Kit Text Recognition (Japanese) 온디바이스 OCR 또는 서버리스 Vision API를 연결.
