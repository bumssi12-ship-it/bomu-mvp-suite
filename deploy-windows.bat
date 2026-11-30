@echo off
chcp 65001 >nul
echo [BOMU 5-in-1 PWA] 로컬 테스트 서버를 시작합니다 (http://localhost:8080)
echo 같은 Wi-Fi의 스마트폰에서 PC IP:8080 으로 접속해 바로 테스트할 수 있습니다.
python -m http.server 8080 --bind 0.0.0.0
pause
