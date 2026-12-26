#!/bin/bash
# Is everything on the car's computer as it should be? Changes nothing: deploy/check.sh [address of the panel]
SITE=${1:-car.metehantech.com}
BAD=0
good() { printf '\033[32m tamam \033[0m %s\n' "$1"; }
bad() { printf '\033[31m SORUN \033[0m %s\n         -> %s\n' "$1" "$2"; BAD=$((BAD + 1)); }
note() { printf '\033[33m not   \033[0m %s\n' "$1"; }

echo "== Bilgisayar"
ROOT=$(findmnt -no SOURCE /)
case $ROOT in /dev/mmcblk*) good "Sistem microSD kartta" ;; *) bad "Sistem kartta değil: $ROOT" "Bu, ev sunucusu olabilir. Düzgün kapat, kartı tak, yeniden aç." ;; esac
if compgen -G '/dev/nvme*' >/dev/null; then
  if findmnt -rno SOURCE | grep -q '^/dev/nvme'; then bad "Sunucu diski bağlı" "Aracı sürme. sudo poweroff ile kapat; dtparam=pciex1=off satırını denetle."
  else bad "Sunucu diski görünüyor (bağlı değil)" "config.txt'deki dtparam=pciex1=off satırı işlememiş. sudo deploy/setup.sh"; fi
else good "Sunucu diski bu sistemden görünmüyor"; fi
POWER=$(vcgencmd get_throttled 2>/dev/null | cut -d= -f2)
if [ "$POWER" = 0x0 ]; then good "Besleme gerilimi yeterli"
elif [ -n "$POWER" ] && [ $((POWER & 0x10001)) != 0 ]; then bad "Besleme gerilimi düştü ($POWER)" "XL4016 5,1 V'a ayarlı mı, kablosu kalın ve kısa mı?"
else note "Güç durumu: ${POWER:-okunamadı}"; fi

echo "== Bağlantılar"
if [ ! -e /dev/ttyAMA0 ]; then bad "STM32'nin hattı (/dev/ttyAMA0) yok" "sudo deploy/setup.sh, sonra sudo reboot"
elif grep -qE 'console=(serial0|ttyAMA0)' /proc/cmdline; then bad "Sistem mesajları STM32'nin hattına gidiyor" "sudo deploy/setup.sh, sonra sudo reboot"
else good "STM32'nin hattı açık"; fi
if [ -e /dev/lidar ]; then good "LiDAR'ın USB kartı takılı"; else bad "LiDAR'ın USB kartı yok" "USB kablosuna bak; lsusb"; fi
if rpicam-hello --list-cameras 2>/dev/null | grep -q '^0 :'; then good "Kamera bulundu"; else bad "Kamera bulunamadı" "Pi kapalıyken kamera kablosunun iki ucuna bak."; fi

echo "== Rover programı"
if systemctl is-active -q rover; then good "Çalışıyor"; else bad "Çalışmıyor" "journalctl -u rover -n 20"; fi
if [ "$(curl -s -o /dev/null -m 5 -w '%{http_code}' http://127.0.0.1:8091/)" = 200 ]; then good "Panel cevap veriyor"
else bad "Panel cevap vermiyor" "Parola verildi mi? python3 -m panel.access, sonra sudo systemctl restart rover"; fi
LAST=$(journalctl -u rover -b -o cat 2>/dev/null | sed -n 's/^.* hindrance: //p' | tail -1)
case $LAST in
  '') note "Program henüz bir şey söylemedi (birkaç saniye sonra yeniden bak)" ;;
  yok) good "Araç kendi sürmeye hazır" ;;
  stm32_missing) bad "STM32'nin hattı açılamıyor" "ls -l /dev/ttyAMA0; kullanıcı dialout grubunda mı?" ;;
  stm32_silent) bad "STM32 susuyor" "Beslemesine ve Pi ile arasındaki üç tele bak (TX-RX çapraz, GND ortak)." ;;
  lidar) bad "LiDAR veri göndermiyor" "USB kablosu ve beslemesi; dönüyor mu?" ;;
  gyro) bad "Jiroskop susuyor" "GY-87'nin kablosu (STM32 PB8, PB7)." ;;
  ranges) bad "Bir mesafe sensörü çalışmıyor" "Hangisi olduğu panelde, aracın çiziminde yazıyor." ;;
  *) note "Araç bekliyor: $LAST (kumanda, anahtar ya da acil stop; panel ne yapılacağını yazar)" ;;
esac

echo "== İnternet"
WIFI=$(nmcli -t -f DEVICE,TYPE,STATE,CONNECTION dev 2>/dev/null | awk -F: '$2=="wifi" && $3=="connected" {print $4}')
if [ -n "$WIFI" ]; then good "Wi-Fi: $WIFI"; else note "Wi-Fi bağlı değil (araçta gerekir): sudo nmtui"; fi
if ! curl -s -o /dev/null -m 6 https://www.cloudflare.com/cdn-cgi/trace; then bad "İnternet yok" "sudo nmtui ile bir ağa bağlan. Araç internetsiz de sürer, yalnız panel açılmaz."
elif [ ! -e /etc/cloudflared/token ]; then note "Tünel kurulmadı; panel internetten açılmaz (sudo deploy/setup.sh)"
elif ! systemctl is-active -q rover-tunnel; then bad "Tünel çalışmıyor" "journalctl -u rover-tunnel -n 20"
elif curl -s -m 10 "https://$SITE/" | grep -q 'C-Rover'; then good "https://$SITE açılıyor"
else bad "https://$SITE açılmıyor" "journalctl -u rover-tunnel -n 20"; fi

echo
if [ $BAD = 0 ]; then echo "Hepsi tamam."; else echo "$BAD sorun var."; exit 1; fi
