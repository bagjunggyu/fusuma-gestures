# Fusuma Gestures for Linux (X11 & Wayland)

리눅스 민트(Cinnamon), 우분투, 데비안 등의 **X11 및 Wayland(GNOME, KDE Plasma)** 환경에서 맥북 스타일의 멀티 터치 제스처([Fusuma](https://github.com/iberianpig/fusuma))를 한 번에 설치하고 설정하는 스크립트입니다.

`fusuma-plugin-sendkey`와 `/dev/uinput` 권한 규칙을 적용하여 X11과 Wayland 모두에서 동일한 설정으로 작동합니다.

## 🚀 빠른 설치 (Quick Start)

터미널을 열고 저장소를 클론한 뒤 설치 스크립트를 실행합니다.

```bash
git clone https://github.com/bagjunggyu/fusuma-gestures
cd fusuma-gestures
chmod +x fusuma.sh && ./fusuma.sh

설치 스크립트가 완료되면 재부팅(또는 로그아웃 후 다시 로그인)해 주세요.
(input 그룹 및 udev 권한 적용을 위해 재부팅이 필요합니다.)
