# Scrcpy Portable for Mac

안드로이드 기기 화면을 Mac에서 보고 조작하는 scrcpy 실행 앱입니다. Intel과 Apple Silicon Mac을 지원하며, Homebrew 없이 사용할 수 있습니다.

## 사용 방법

1. `Scrcpy-Portable-Mac.zip`을 내려받아 압축을 풉니다.
2. 안드로이드 기기에서 개발자 옵션과 USB 디버깅을 켜고, 데이터 전송이 가능한 USB 케이블로 Mac에 연결합니다.
3. `Scrcpy Portable` 앱을 실행하고 기기의 USB 디버깅 허용 요청을 승인합니다.
4. 한글 입력을 사용하려면 기기 설정에서 물리 키보드의 한국어 입력을 설정합니다.

앱은 Apple 개발자 서명 및 공증을 받지 않아 macOS에서 실행을 차단할 수 있습니다. 앱을 열려고 시도한 뒤 시스템 설정의 개인정보 보호 및 보안에서 실행을 허용할 수 있습니다.

## 구성 및 검증

- scrcpy 5.0.1의 공식 macOS 배포 파일과 포함된 adb를 사용합니다.
- 한글 입력을 위해 `--keyboard=uhid` 옵션을 사용합니다.
- Intel Mac에서 scrcpy 및 adb의 버전 실행과 배포 ZIP의 무결성을 확인했습니다. Apple Silicon과 실제 기기 연결은 별도로 검증하지 않았습니다.
- scrcpy 원본 및 라이선스: https://github.com/Genymobile/scrcpy (각 아키텍처의 라이선스는 배포 ZIP 안에도 포함되어 있습니다).
- `portable.applescript`는 앱 실행에 사용한 스크립트입니다.
