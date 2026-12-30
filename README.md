# Fusuma Gestures for Linux (X11 & Wayland)

리눅스 민트(Cinnamon), 우분투, 데비안 등의 **X11 및 Wayland(GNOME, KDE Plasma)** 환경에서 멀티 터치 제스처([Fusuma](https://github.com/iberianpig/fusuma))를 한 번에 설치하고 설정하는 스크립트입니다. 
제미나이와 함께 만들었습니다.

`fusuma-plugin-sendkey`와 `/dev/uinput` 권한 규칙을 적용하여 X11과 Wayland 모두에서 동일한 설정으로 작동합니다.

## ⚠️ 사전 준비: 단축키 등록 먼저 확인하기
`config.yml`의 제스처는 키보드 단축키 입력을 대신 실행하는 방식으로 동작합니다. 
원활한 작동을 위해 시스템에 아래 단축키들이 먼저 등록되어 있는지 확인하세요.
아래는 제가 사용하는 단축키입니다.

* **시스템 설정 → 단축키**
  * 창 닫기: `Alt + Q` (세 손가락 아래로)
  * 창 최대화: `Alt + W` (세 손가락 위로)
  * 창 최소화: `Alt + E`
  * 전체화면 보기: `Super + W` (네 손가락 위로, 한 번 더 하면 제자리)
* **파일 브라우저 단축키:**
  * 뒤로 가기: `Alt + ←` (세 손가락 왼쪽)
  * 앞으로 가기: `Alt + →` (세 손가락 오른쪽)
* **웹 브라우저 단축키:**
  * 현재 탭 닫기: `Ctrl + W` (네 손가락 아래로)
  * 다음 탭 이동: `Ctrl + Tab` (네 손가락 오른쪽)
  * 이전 탭 이동: `Ctrl + PageUp` (네 손가락 왼쪽, 브라우저에서 `Ctrl + Shift + Tab`과 동일하게 동작)
    
* **KDE Plasma (Wayland):** KWin 기본 4손가락 위로 스와이프 제스처와 충돌하여 전체 화면(`Super+W`) 대신 작업 공간이 열릴 수 있습니다. `[시스템 설정] → [창 관리] → [데스크톱 효과]`에서 **한눈에 보기** 체크를 해제하면 정상 작동합니다.

## 🚀 빠른 설치 (Quick Start)

터미널을 열고 저장소를 클론한 뒤 설치 스크립트를 실행합니다.
설치 스크립트가 완료되면 재부팅(또는 로그아웃 후 다시 로그인)해 주세요.
(input 그룹 및 udev 권한 적용을 위해 재부팅이 필요합니다.)

```bash
git clone https://github.com/bagjunggyu/fusuma-gestures
cd fusuma-gestures
chmod +x fusuma.sh && ./fusuma.sh
