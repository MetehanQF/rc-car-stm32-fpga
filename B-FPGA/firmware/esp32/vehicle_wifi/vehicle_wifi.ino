// =============================================================================
// vehicle_wifi.ino — Araç ESP32'si (Kişi 3, Bölüm A)
// EEE401 HDL Proje, Grup #2 — MetehanTech uzaktan kontrollü araç
//
// Telefon/tabletten "x,y" alır, doğrular ve FPGA'ya "x,y\n" olarak iletir:
//   Telefon : Wi-Fi AP "MetehanTech-Arac" -> joystick sayfası -> WebSocket
//   FPGA    : Serial2 TX = GPIO17 -> 330 Ω -> 40 pin konnektör pin 33 (R135)
//             115200 8N1. FPGA'daki kumanda_alici.v DEĞİŞMEDİ.
//
// GÜVENLİK KURALLARI (Bölüm A3):
//   - Gelen her geçerli satır FPGA'ya sadece BİR kez gönderilir.
//   - ESP32 son komutu kendi başına TEKRARLAMAZ. Kaynak susarsa ESP32 de susar,
//     FPGA'daki 300 ms bekçi aracı durdurur.
//   - 0..4095 dışı ya da bozuk satır FPGA'ya gönderilmez.
//   - Aynı anda sadece bir telefon sürebilir.
//
// Gerekli kütüphane (Arduino IDE > Kütüphane Yöneticisi):
//   "WebSockets" — Markus Sattler (Links2004)
// Kart: "ESP32 Dev Module", Partition Scheme varsayılan kalabilir.
// =============================================================================

#include <WiFi.h>
#include <WebServer.h>
#include <DNSServer.h>
#include <ESPmDNS.h>
#include <WebSocketsServer.h>
#include "config.h"

// ------------------------------- Ayarlar ------------------------------------
#define AP_ADI          WIFI_AP_SSID      // config.h
#define AP_SIFRE        WIFI_AP_PASSWORD  // config.h, en az 8 karakter
#define MDNS_ADI        "arac"            // -> http://arac.local

#define FPGA_TX_PIN     17                // Serial2 TX -> FPGA R135
#define FPGA_RX_PIN     16                // kullanılmıyor (R133 yedek hat için)
#define FPGA_BAUD       115200

#define SERI_LOG        1                 // 1: FPGA'ya giden her satır USB seri monitöre de yazılır (A5 testi)

// ------------------------------- Nesneler -----------------------------------
const IPAddress AP_IP(192, 168, 4, 1);
const IPAddress AP_MASKE(255, 255, 255, 0);

WebServer        sunucu(80);
WebSocketsServer ws(81);
DNSServer        dns;

uint8_t aktifTelefon = 255;               // 255 = sürücü telefon yok

// ------------------------- Telefon sayfası (HTML) ---------------------------
// İnternetten hiçbir şey yüklemez (CDN yok). Her şey bu metnin içinde.
// Mor tema (#A020F0 / #6A0DAD / #800080 / #660099); GAZ/YÖN göstergeleri sadece gösterim, gönderilen satır değişmedi.
static const char SAYFA[] PROGMEM = R"rawliteral(<!DOCTYPE html>
<html lang="tr"><head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1,maximum-scale=1,user-scalable=no,viewport-fit=cover">
<meta name="theme-color" content="#0c0614">
<title>Araç Kumandası</title>
<style>
:root{--bg:#0c0614;--p1:#6A0DAD;--p2:#A020F0;--p3:#f0d4ff;--p4:#800080;--p5:#660099;--yazi:#f5edff;--soluk:#b394c9;--ok:#34d399;--hata:#fb7185;--kart:rgba(255,255,255,.045);--kenar:rgba(160,32,240,.24)}
*{box-sizing:border-box;margin:0;padding:0;-webkit-user-select:none;user-select:none;-webkit-tap-highlight-color:transparent}
html,body{height:100%;overflow:hidden;overscroll-behavior:none;touch-action:none}
body{font-family:system-ui,-apple-system,"Segoe UI",Roboto,sans-serif;color:var(--yazi);display:flex;flex-direction:column;
 background:radial-gradient(90% 60% at 10% 0%,rgba(102,0,153,.55) 0%,transparent 60%),radial-gradient(80% 60% at 100% 100%,rgba(128,0,128,.5) 0%,transparent 65%),var(--bg);
 padding:env(safe-area-inset-top) env(safe-area-inset-right) env(safe-area-inset-bottom) env(safe-area-inset-left)}
header{display:flex;justify-content:space-between;align-items:center;padding:14px 18px 6px}
.marka{display:flex;align-items:center;gap:11px}
.logo{width:36px;height:36px;border-radius:11px;display:grid;place-items:center;
 background:linear-gradient(135deg,var(--p2),var(--p5));box-shadow:0 0 22px rgba(160,32,240,.6),inset 0 1px 0 rgba(255,255,255,.3)}
.logo svg{width:22px;height:22px}
h1{font-size:19px;font-weight:800;letter-spacing:.2px;line-height:1.1;
 background:linear-gradient(90deg,#fff,#f0d4ff 45%,#c86bff);-webkit-background-clip:text;background-clip:text;color:transparent}
#durum{display:flex;align-items:center;gap:8px;padding:8px 13px;border-radius:999px;background:var(--kart);border:1px solid var(--kenar);
 font-size:13px;font-weight:650;-webkit-backdrop-filter:blur(10px);backdrop-filter:blur(10px)}
#nokta{width:9px;height:9px;border-radius:50%;background:var(--hata);box-shadow:0 0 10px var(--hata)}
#durum.ok #nokta{background:var(--ok);box-shadow:0 0 10px var(--ok);animation:nabiz 1.6s ease-in-out infinite}
@keyframes nabiz{50%{opacity:.35}}
main{flex:1;display:flex;align-items:center;justify-content:center;gap:5vmin;padding:2vmin 5vmin 3vmin;min-height:0}
@media (orientation:portrait){main{flex-direction:column}}
#alan{position:relative;flex:none;width:min(68vmin,400px);height:min(68vmin,400px);border-radius:50%;touch-action:none;
 background:radial-gradient(circle,rgba(160,32,240,.22) 0%,rgba(106,13,173,.08) 52%,rgba(106,13,173,0) 70%),
 radial-gradient(circle,transparent 0 31%,rgba(160,32,240,.16) 31.3% 31.8%,transparent 32% 63%,rgba(160,32,240,.16) 63.3% 63.8%,transparent 64%);
 border:1.5px solid var(--kenar);box-shadow:inset 0 0 50px rgba(106,13,173,.35),0 0 60px rgba(160,32,240,.18)}
#alan::before,#alan::after{content:"";position:absolute;background:var(--kenar)}
#alan::before{left:50%;top:9%;bottom:9%;width:1px}
#alan::after{top:50%;left:9%;right:9%;height:1px}
.isaret{position:absolute;font-size:12px;color:var(--soluk);opacity:.7;transition:color .15s,opacity .15s}
.isaret.y{left:50%;transform:translateX(-50%)}.isaret.x{top:50%;transform:translateY(-50%)}
#oku{top:3.5%}#oka{bottom:3.5%}#oks{left:4%}#okg{right:4%}
.isaret.yan{color:var(--p3);opacity:1;text-shadow:0 0 10px var(--p2)}
#halka{position:absolute;inset:-1px;border-radius:50%;border:2px solid transparent;transition:border-color .2s,box-shadow .2s;pointer-events:none}
#alan.aktif #halka{border-color:rgba(160,32,240,.65);box-shadow:0 0 30px rgba(160,32,240,.4)}
#topuz{position:absolute;left:50%;top:50%;width:32%;height:32%;margin:-16% 0 0 -16%;border-radius:50%;z-index:2;pointer-events:none;
 background:radial-gradient(circle at 34% 28%,#f6e3ff 0%,#c86bff 22%,var(--p2) 45%,var(--p1) 75%,var(--p5) 100%);
 box-shadow:0 0 30px rgba(160,32,240,.7),0 10px 22px rgba(0,0,0,.55),inset 0 -8px 14px rgba(0,0,0,.28);transition:transform .18s cubic-bezier(.3,1.4,.5,1)}
#alan.aktif #topuz{transition:none}
.panel{display:flex;flex-direction:column;gap:12px;width:min(86vw,320px);flex:none}
.kart{background:var(--kart);border:1px solid var(--kenar);border-radius:18px;padding:14px 16px;-webkit-backdrop-filter:blur(12px);backdrop-filter:blur(12px)}
.olcu{display:grid;grid-template-columns:62px 1fr 50px;align-items:center;gap:10px;font-size:12.5px;color:var(--soluk);font-weight:600}
.olcu+.olcu{margin-top:11px}
.cubuk{position:relative;height:8px;border-radius:99px;background:rgba(255,255,255,.07);overflow:hidden}
.cubuk::after{content:"";position:absolute;left:50%;top:-2px;bottom:-2px;width:1px;background:rgba(255,255,255,.25)}
.cubuk i{position:absolute;top:0;bottom:0;left:50%;width:0;border-radius:99px;background:linear-gradient(90deg,var(--p4),var(--p2));box-shadow:0 0 10px rgba(160,32,240,.65)}
.deger{font-variant-numeric:tabular-nums;color:var(--yazi);font-weight:800;text-align:right;font-size:14px}
#dur{height:min(20vmin,92px);border:0;border-radius:20px;color:#fff;font:inherit;font-size:min(7vmin,28px);font-weight:900;letter-spacing:4px;touch-action:none;
 background:linear-gradient(135deg,#fb7185,#e11d48 55%,#9f1239);box-shadow:0 12px 30px rgba(225,29,72,.35),inset 0 1px 0 rgba(255,255,255,.25);transition:transform .08s}
#dur small{display:block;font-size:10.5px;letter-spacing:1.5px;font-weight:600;opacity:.8;margin-top:2px}
#dur:active{transform:scale(.97)}
#dur.kilit{background:linear-gradient(135deg,var(--p5),#2a0040);box-shadow:inset 0 0 0 2px #fb7185,0 0 26px rgba(251,113,133,.3)}
#bilgi{text-align:center;font-size:11.5px;color:var(--soluk);letter-spacing:.5px;padding:0 0 10px;font-variant-numeric:tabular-nums}
#mesaj{position:fixed;inset:0;display:none;flex-direction:column;align-items:center;justify-content:center;gap:10px;text-align:center;padding:28px;z-index:5;
 background:rgba(12,6,20,.88);-webkit-backdrop-filter:blur(8px);backdrop-filter:blur(8px)}
#mesaj b{font-size:24px}#mesaj span{color:var(--soluk);font-size:15px}
</style></head>
<body>
<header>
 <div class="marka"><div class="logo"><svg viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 16V11l2-5h10l2 5v5"/><path d="M4 16h16"/><circle cx="7.5" cy="16.5" r="1.8" fill="#fff"/><circle cx="16.5" cy="16.5" r="1.8" fill="#fff"/><path d="M7 11h10"/></svg></div><h1>Araç Kumandası</h1></div>
 <div id="durum"><span id="nokta"></span><span id="durumYazi">Bağlanıyor…</span></div>
</header>
<main>
 <div id="alan"><div id="halka"></div>
  <span class="isaret y" id="oku">▲</span><span class="isaret y" id="oka">▼</span><span class="isaret x" id="oks">◀</span><span class="isaret x" id="okg">▶</span>
  <div id="topuz"></div></div>
 <div class="panel">
  <div class="kart">
   <div class="olcu"><span>GAZ</span><div class="cubuk"><i id="gazC"></i></div><span class="deger" id="gazD">0%</span></div>
   <div class="olcu"><span>YÖN</span><div class="cubuk"><i id="yonC"></i></div><span class="deger" id="yonD">0%</span></div>
  </div>
  <button id="dur">DUR<small>dokun: kilitle</small></button>
 </div>
</main>
<div id="bilgi">x=2048 · y=2048</div>
<div id="mesaj"><b>Araç kullanımda</b><span>Başka bir telefon sürüyor. Birazdan tekrar denenecek.</span></div>
<script>
(function(){
  "use strict";
  var MERKEZ = 2048;
  var ws = null, bagli = false, mesgul = false, zamanlayici = null, tekrarZaman = null;
  var x = MERKEZ, y = MERKEZ, durKilit = false, parmak = null;
  var $ = function (id) { return document.getElementById(id); };
  var alan = $("alan"), topuz = $("topuz"), durumEl = $("durum"), durumYazi = $("durumYazi");
  var bilgi = $("bilgi"), mesaj = $("mesaj"), durBtn = $("dur");

  function durumGoster(ok, yazi) {
    durumEl.className = ok ? "ok" : "";
    durumYazi.textContent = yazi;
  }

  // GAZ / YÖN çubukları ve ok işaretleri (sadece gösterim)
  function cubuk(el, yaziEl, v) {             // v: -100..+100
    el.style.left = (v >= 0 ? 50 : 50 + v / 2) + "%";
    el.style.width = Math.abs(v) / 2 + "%";
    yaziEl.textContent = (v > 0 ? "+" : "") + v + "%";
  }
  function gosterge() {
    var gx = durKilit ? MERKEZ : x, gy = durKilit ? MERKEZ : y;
    var yon = Math.round((gx - MERKEZ) / 20.48), gaz = Math.round((gy - MERKEZ) / 20.48);
    yon = Math.max(-100, Math.min(100, yon)); gaz = Math.max(-100, Math.min(100, gaz));
    cubuk($("gazC"), $("gazD"), gaz);
    cubuk($("yonC"), $("yonD"), yon);
    $("oku").className = "isaret y" + (gaz > 10 ? " yan" : "");
    $("oka").className = "isaret y" + (gaz < -10 ? " yan" : "");
    $("okg").className = "isaret x" + (yon > 10 ? " yan" : "");
    $("oks").className = "isaret x" + (yon < -10 ? " yan" : "");
    bilgi.textContent = durKilit ? "DUR kilitli · açmak için tekrar dokun" : "x=" + x + " · y=" + y;
  }

  function satir() { return durKilit ? MERKEZ + "," + MERKEZ : x + "," + y; }

  // Sadece sayfa görünür ve bağlıyken gönderilir.
  function gonder() {
    if (bagli && ws && ws.readyState === 1 && !document.hidden) ws.send(satir());
  }

  function gondermeyiBaslat() { if (!zamanlayici) zamanlayici = setInterval(gonder, 100); } // 10 Hz
  function gondermeyiDurdur() { if (zamanlayici) { clearInterval(zamanlayici); zamanlayici = null; } }

  function baglan() {
    if (ws || document.hidden) return;
    try { ws = new WebSocket("ws://" + location.hostname + ":81/"); }
    catch (e) { ws = null; tekrarDene(1000); return; }
    ws.onmessage = function (e) {
      if (e.data === "OK") {
        bagli = true; mesgul = false; mesaj.style.display = "none";
        durumGoster(true, "Bağlı"); gonder(); gondermeyiBaslat();
      } else if (e.data === "BUSY") {
        mesgul = true; mesaj.style.display = "flex";
      }
    };
    ws.onclose = function () {
      ws = null; bagli = false; gondermeyiDurdur();
      durumGoster(false, mesgul ? "Kullanımda" : "Bağlantı yok");
      tekrarDene(mesgul ? 3000 : 1000);
    };
    ws.onerror = function () { try { ws.close(); } catch (e) {} };
  }

  function tekrarDene(ms) {
    if (tekrarZaman || document.hidden) return;
    tekrarZaman = setTimeout(function () { tekrarZaman = null; baglan(); }, ms);
  }

  // Sayfa arka plana atılır ya da kapanırsa gönderme durur, bağlantı kapanır.
  function arkaPlan() {
    merkezeDon(false);
    gondermeyiDurdur(); bagli = false;
    if (tekrarZaman) { clearTimeout(tekrarZaman); tekrarZaman = null; }
    if (ws) { try { ws.close(); } catch (e) {} }
    durumGoster(false, "Durduruldu");
  }
  document.addEventListener("visibilitychange", function () {
    if (document.hidden) arkaPlan(); else baglan();
  });
  window.addEventListener("pagehide", arkaPlan);
  window.addEventListener("blur", function () { merkezeDon(true); });

  // ------------------- Joystick -------------------
  function topuzKoy(dx, dy) { topuz.style.transform = "translate(" + dx + "px," + dy + "px)"; }

  function eksen(oran) { // oran: -1..+1 -> 0..4095, ortada 2048
    var v = oran >= 0 ? MERKEZ + oran * 2047 : MERKEZ + oran * 2048;
    v = Math.round(v);
    return v < 0 ? 0 : (v > 4095 ? 4095 : v);
  }

  function hareket(e) {
    var r = alan.getBoundingClientRect();
    var cx = r.left + r.width / 2, cy = r.top + r.height / 2;
    var R = (r.width - topuz.offsetWidth) / 2;
    var dx = e.clientX - cx, dy = e.clientY - cy;
    var d = Math.sqrt(dx * dx + dy * dy);
    if (d > R) { dx = dx * R / d; dy = dy * R / d; }
    topuzKoy(dx, dy);
    x = eksen(dx / R);          // + sağ
    y = eksen(-dy / R);         // + ileri (ekranda yukarı)
    gosterge();
  }

  // Parmak kalkınca HEMEN 2048,2048
  function merkezeDon(hemenGonder) {
    parmak = null; x = MERKEZ; y = MERKEZ; topuzKoy(0, 0);
    alan.classList.remove("aktif");
    gosterge();
    if (hemenGonder) gonder();
  }

  alan.addEventListener("pointerdown", function (e) {
    e.preventDefault();
    parmak = e.pointerId;
    try { alan.setPointerCapture(e.pointerId); } catch (er) {}
    alan.classList.add("aktif");
    hareket(e);
  });
  alan.addEventListener("pointermove", function (e) {
    if (e.pointerId === parmak) { e.preventDefault(); hareket(e); }
  });
  ["pointerup", "pointercancel", "lostpointercapture"].forEach(function (t) {
    alan.addEventListener(t, function (e) { if (e.pointerId === parmak) merkezeDon(true); });
  });

  // DUR: dokununca kilitlenir (sürekli 2048,2048), tekrar dokununca açılır.
  durBtn.addEventListener("pointerdown", function (e) {
    e.preventDefault();
    durKilit = !durKilit;
    durBtn.className = durKilit ? "kilit" : "";
    durBtn.innerHTML = durKilit ? "KİLİTLİ<small>dokun: aç</small>" : "DUR<small>dokun: kilitle</small>";
    if (navigator.vibrate) navigator.vibrate(30);
    merkezeDon(true);
  });

  document.addEventListener("contextmenu", function (e) { e.preventDefault(); });
  durumGoster(false, "Bağlanıyor…");
  gosterge();
  baglan();
})();
</script>
</body></html>
)rawliteral";

// --------------------------- Satır doğrulama --------------------------------
// "x,y" (sonunda \r ve/veya \n olabilir). x,y: 1..4 hane, 0..4095.
// Başka her şey (harf, boşluk, eksi, çift virgül, 5 hane...) -> false.
// [SATIR_COZ_BASLA]
bool satirCoz(const char *s, size_t n, int &x, int &y) {
  while (n > 0 && (s[n - 1] == '\n' || s[n - 1] == '\r')) n--;   // satır sonunu at
  int deger[2] = {0, 0};
  int alan = 0, hane = 0;
  for (size_t i = 0; i < n; i++) {
    char c = s[i];
    if (c >= '0' && c <= '9') {
      if (++hane > 4) return false;
      deger[alan] = deger[alan] * 10 + (c - '0');
    } else if (c == ',' && alan == 0 && hane > 0) {
      alan = 1; hane = 0;
    } else {
      return false;
    }
  }
  if (alan != 1 || hane == 0) return false;
  if (deger[0] > 4095 || deger[1] > 4095) return false;
  x = deger[0]; y = deger[1];
  return true;
}
// [SATIR_COZ_BITIS]

// FPGA'ya tek sefer gönder (ve A5 testi için USB seriye de yaz)
void fpgayaGonder(int x, int y, const char *kaynak) {
  char buf[16];
  int n = snprintf(buf, sizeof(buf), "%d,%d\n", x, y);
  Serial2.write((const uint8_t *)buf, n);
#if SERI_LOG
  Serial.print('['); Serial.print(kaynak); Serial.print("] ");
  Serial.write((const uint8_t *)buf, n);
#endif
}

// ------------------------------ WebSocket -----------------------------------
void wsOlay(uint8_t num, WStype_t tip, uint8_t *veri, size_t uzunluk) {
  switch (tip) {
    case WStype_CONNECTED:
      if (aktifTelefon == 255) {
        aktifTelefon = num;
        ws.sendTXT(num, "OK");
        Serial.printf("# Telefon %u bağlandı (sürücü)\n", num);
      } else {
        ws.sendTXT(num, "BUSY");               // aynı anda tek telefon
        ws.disconnect(num);
        Serial.printf("# Telefon %u reddedildi: araç kullanımda\n", num);
      }
      break;

    case WStype_DISCONNECTED:
      if (num == aktifTelefon) {
        aktifTelefon = 255;
        Serial.printf("# Sürücü telefon %u ayrıldı\n", num);
      }
      break;

    case WStype_TEXT:
      if (num != aktifTelefon) return;          // sadece sürücü telefon
      {
        int x, y;
        if (satirCoz((const char *)veri, uzunluk, x, y))
          fpgayaGonder(x, y, "TEL");            // bir kez; tekrar YOK
      }
      break;

    default:
      break;
  }
}

// ------------------------------ Web sunucu ----------------------------------
void sayfaGonder() {
  sunucu.sendHeader("Cache-Control", "no-store");
  sunucu.send_P(200, "text/html; charset=utf-8", SAYFA);
}

// Captive portal: telefon hangi adresi sorarsa sorsun sayfaya yönlendir.
void yonlendir() {
  sunucu.sendHeader("Location", "http://192.168.4.1/", true);
  sunucu.send(302, "text/plain", "");
}

// --------------------------------- setup ------------------------------------
void setup() {
  Serial.begin(115200);
  Serial2.begin(FPGA_BAUD, SERIAL_8N1, FPGA_RX_PIN, FPGA_TX_PIN);

  WiFi.mode(WIFI_AP);
  WiFi.softAPConfig(AP_IP, AP_IP, AP_MASKE);
  WiFi.softAP(AP_ADI, AP_SIFRE);
  WiFi.setSleep(false);                         // gecikme olmasın

  dns.start(53, "*", AP_IP);                    // tüm alan adları -> 192.168.4.1
  if (MDNS.begin(MDNS_ADI)) MDNS.addService("http", "tcp", 80);

  sunucu.on("/", sayfaGonder);
  sunucu.onNotFound(yonlendir);                 // generate_204, hotspot-detect.html...
  sunucu.begin();

  ws.begin();
  ws.onEvent(wsOlay);
  ws.enableHeartbeat(1000, 600, 2);             // kopan telefonu ~3 s'de serbest bırak

  Serial.println();
  Serial.println("# MetehanTech araç ESP32 hazır");
  Serial.printf("# Wi-Fi: %s  sayfa: http://192.168.4.1  /  http://%s.local\n", AP_ADI, MDNS_ADI);
  Serial.printf("# FPGA: Serial2 TX=GPIO%d, %d 8N1\n", FPGA_TX_PIN, FPGA_BAUD);
}

// ---------------------------------- loop ------------------------------------
void loop() {
  dns.processNextRequest();
  sunucu.handleClient();
  ws.loop();
}
