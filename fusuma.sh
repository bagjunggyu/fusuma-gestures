#!/bin/bash

# 1. 패키지 의존성 정리 및 필수 패키지 설치
sudo apt update
sudo apt install -f -y
sudo apt install libinput-tools ruby ruby-dev -y

# 2. input 그룹에 현재 사용자 추가 및 /dev/uinput 권한 설정 (Wayland 필수)
sudo gpasswd -a "$USER" input
echo 'KERNEL=="uinput", MODE="0660", GROUP="input", OPTIONS+="static_node=uinput"' | sudo tee /etc/udev/rules.d/60-udev-fusuma.rules > /dev/null
sudo udevadm control --reload-rules && sudo udevadm trigger

# 3. Fusuma 및 Wayland/X11 겸용 sendkey 플러그인 설치
sudo gem install fusuma fusuma-plugin-sendkey

# 4. 설정 폴더 생성 및 config.yml 적용
mkdir -p "$HOME/.config/fusuma"
if [ -f "./config.yml" ]; then
    cp -f ./config.yml "$HOME/.config/fusuma/config.yml"
else
    echo "경고: 현재 폴더에 config.yml 파일이 없습니다."
fi

# 5. 시작 애플리케이션(.desktop) 자동 등록
mkdir -p "$HOME/.config/autostart"
cat << 'EOF' > "$HOME/.config/autostart/fusuma.desktop"
[Desktop Entry]
Type=Application
Name=Fusuma
Comment=Multitouch gestures with libinput driver
Exec=fusuma -d
Icon=input-touchpad
Terminal=false
Categories=Utility;
X-GNOME-Autostart-enabled=true
EOF

echo "설치 및 시작 프로그램 등록이 모두 완료되었습니다! 재부팅 후 바로 사용하실 수 있습니다."
