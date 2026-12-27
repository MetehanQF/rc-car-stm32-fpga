#!/bin/bash
# Makes a fresh Raspberry Pi OS Lite (64-bit) card into the car's computer: the rover's program, its panel and the
# Cloudflare tunnel, all started by themselves. Run it on the Pi 5 that was started from that card:
#
#   sudo deploy/setup.sh
#
# Running it again changes only what is missing. How to get this far: ../docs/arac-karti.md
set -euo pipefail

say() { printf '\n\033[1m%s\033[0m\n' "$*"; }
stop() { printf '\n\033[31mDURDU:\033[0m %s\n' "$*" >&2; exit 1; }

HERE=$(cd "$(dirname "$0")/.." && pwd)
WHO=${SUDO_USER:-}
BOOT=/boot/firmware

[ "$(id -u)" = 0 ] || stop "sudo ile çalıştır: sudo deploy/setup.sh"
{ [ -n "$WHO" ] && [ "$WHO" != root ]; } || stop "Kendi kullanıcınla gir ve sudo ile çalıştır; root olarak değil."

# The same Pi is the home server when this card is out. Nothing below may ever happen on the server's own disk.
ROOT=$(findmnt -no SOURCE /)
case $ROOT in
  /dev/mmcblk*) ;;
  *) stop "Sistem microSD karttan açılmamış ($ROOT). Burası sunucu olabilir, hiçbir şeye dokunmadım." ;;
esac
grep -q 'Raspberry Pi 5' /proc/device-tree/model || stop "Bu bir Raspberry Pi 5 değil."
[ -f $BOOT/config.txt ] || stop "$BOOT/config.txt yok. Karta Raspberry Pi OS Lite (64-bit) yazılmalı."
[ "$(dpkg --print-architecture)" = arm64 ] || stop "Sistem 64 bit değil. Raspberry Pi OS Lite (64-bit) yaz."

say "1/6 Paketler"
apt-get update -q
apt-get install -y -q python3-numpy python3-scipy python3-pil curl ca-certificates
command -v rpicam-vid >/dev/null || apt-get install -y -q rpicam-apps-lite

say "2/6 Donanım ayarları"
if ! grep -q '^# rover begin' $BOOT/config.txt; then
  cp $BOOT/config.txt $BOOT/config.txt.before-rover
  cat >> $BOOT/config.txt <<'END'

# rover begin
[all]
# the STM32, on GPIO 14 and 15: /dev/ttyAMA0
dtparam=uart0=on
# should the home server's disk be connected all the same, this system does not see it
dtparam=pciex1=off
# the 5.1 V converter cannot tell the Pi over USB-C how much it gives; without this the USB ports get 0.6 A in all
usb_max_current_enable=1
# rover end
END
fi
# the system must not talk on the STM32's line
if grep -qE 'console=(serial0|ttyAMA0)' $BOOT/cmdline.txt; then
  sed -E -i.before-rover 's/ ?console=(serial0|ttyAMA0)(,[0-9a-z]+)?//g; s/^ +//' $BOOT/cmdline.txt
fi

cat > /etc/udev/rules.d/60-rover.rules <<'END'
# The only USB serial port on the car is the LiDAR's; its number changes when it is plugged in again.
SUBSYSTEM=="tty", KERNEL=="ttyUSB*|ttyACM*", SYMLINK+="lidar"
# Should the server's disk be seen after all, nothing can be written to it.
ACTION=="add|change", SUBSYSTEM=="block", KERNEL=="nvme*", RUN+="/usr/sbin/blockdev --setro /dev/%k"
END
usermod -aG dialout,video "$WHO"

say "3/6 Rover programı"
sed -e "s|^User=.*|User=$WHO|" -e "s|^WorkingDirectory=.*|WorkingDirectory=$HERE|" "$HERE/deploy/rover.service" > /etc/systemd/system/rover.service

say "4/6 Panelin parolası"
HOME_OF=$(getent passwd "$WHO" | cut -d: -f6)
if [ -s "$HOME_OF/.config/rover/panel.json" ]; then
  echo "Zaten var. Değiştirmek için: cd $HERE && python3 -m panel.access"
else
  echo "En az 10 karakter. Yazarken ekranda görünmez."
  until (cd "$HERE" && sudo -u "$WHO" -H python3 -m panel.access); do echo "Yeniden dene (çıkmak için Ctrl+C)."; done
fi

say "5/6 Cloudflare tüneli"
if ! command -v cloudflared >/dev/null; then
  curl -fsSL https://pkg.cloudflare.com/cloudflare-main.gpg -o /usr/share/keyrings/cloudflare.gpg
  echo 'deb [signed-by=/usr/share/keyrings/cloudflare.gpg] https://pkg.cloudflare.com/cloudflared any main' > /etc/apt/sources.list.d/cloudflared.list
  apt-get update -q
  apt-get install -y -q cloudflared
fi
if [ -s /etc/cloudflared/token ]; then
  echo "Anahtar zaten var. Değiştirmek için /etc/cloudflared/token dosyasını silip bunu yeniden çalıştır."
else
  echo "Cloudflare'deki tünelin anahtarını (ya da 'cloudflared ... eyJ...' komutunun tamamını) yapıştır, Enter'a bas."
  echo "Ekranda görünmez. Şimdi istemiyorsan boş bırak; panel yalnız internetten açılmaz."
  while IFS= read -rs PASTED && [ -n "$PASTED" ]; do
    TOKEN=$(grep -oE 'eyJ[A-Za-z0-9+/=_-]{60,}' <<<"$PASTED" | head -1 || true)
    if python3 -c 'import base64,json,sys; t=sys.stdin.read().strip(); d=json.loads(base64.urlsafe_b64decode(t.replace("+","-").replace("/","_")+"="*(-len(t)%4))); sys.exit(not {"a","t","s"} <= set(d))' <<<"$TOKEN" 2>/dev/null; then
      install -d -m 700 /etc/cloudflared
      (umask 077; printf '%s\n' "$TOKEN" > /etc/cloudflared/token)
      echo "Anahtar kaydedildi."
      break
    fi
    echo "Bu bir tünel anahtarına benzemiyor. Yeniden yapıştır ya da boş bırak."
  done
  unset PASTED TOKEN
fi
install -m 644 "$HERE/deploy/rover-tunnel.service" /etc/systemd/system/rover-tunnel.service

say "6/6 Açılışta başlasın"
systemctl daemon-reload
systemctl enable rover
if [ -s /etc/cloudflared/token ]; then systemctl enable rover-tunnel; fi

say "Bitti."
echo "Yeniden başlat:            sudo reboot"
echo "Bir dakika sonra denetle:  $HERE/deploy/check.sh"
