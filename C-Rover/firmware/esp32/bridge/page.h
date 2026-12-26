/* The phone page. Loads nothing from the internet: the phone has none while it is on the rover's network.
 * To look at it on a computer: python3 tools/simulate.py */
#pragma once

static const char PAGE[] PROGMEM = R"rawliteral(<!DOCTYPE html>
<html lang="tr"><head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1,maximum-scale=1,user-scalable=no,viewport-fit=cover">
<meta name="theme-color" content="#0c0614">
<title>Rover</title>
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
#durum.bekle #nokta{background:#fbbf24;box-shadow:0 0 10px #fbbf24}
#durum.ok #nokta{background:var(--ok);box-shadow:0 0 10px var(--ok);animation:nabiz 1.6s ease-in-out infinite}
#pil{color:var(--soluk);font-variant-numeric:tabular-nums}#pil:not(:empty){padding-left:8px;border-left:1px solid var(--kenar)}#pil.az{color:var(--hata)}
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
#alan.pasif{opacity:.45}
#hiz{display:grid;grid-template-columns:repeat(3,1fr);gap:4px;padding:4px;border-radius:16px;background:var(--kart);border:1px solid var(--kenar)}
#hiz button{height:44px;border:0;border-radius:12px;background:none;color:var(--soluk);font:inherit;font-size:14px;font-weight:700}
#hiz button.secili{background:linear-gradient(135deg,var(--p2),var(--p5));color:#fff}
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
#bilgi{text-align:center;font-size:14px;line-height:1.35;min-height:calc(2.7em + 10px);color:var(--soluk);padding:0 18px 10px}
#mesaj{position:fixed;inset:0;display:none;flex-direction:column;align-items:center;justify-content:center;gap:10px;text-align:center;padding:28px;z-index:5;
 background:rgba(12,6,20,.88);-webkit-backdrop-filter:blur(8px);backdrop-filter:blur(8px)}
#mesaj b{font-size:24px}#mesaj span{color:var(--soluk);font-size:15px}
</style></head>
<body>
<header>
 <div class="marka"><div class="logo"><svg viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 16V11l2-5h10l2 5v5"/><path d="M4 16h16"/><circle cx="7.5" cy="16.5" r="1.8" fill="#fff"/><circle cx="16.5" cy="16.5" r="1.8" fill="#fff"/><path d="M7 11h10"/></svg></div><h1>Rover</h1></div>
 <div id="durum"><span id="nokta"></span><span id="durumYazi">Bağlanıyor…</span><span id="pil"></span></div>
</header>
<main>
 <div id="alan"><div id="halka"></div>
  <span class="isaret y" id="oku">▲</span><span class="isaret y" id="oka">▼</span><span class="isaret x" id="oks">◀</span><span class="isaret x" id="okg">▶</span>
  <div id="topuz"></div></div>
 <div class="panel">
  <div class="kart">
   <div class="olcu"><span>SOL</span><div class="cubuk"><i id="solC"></i></div><span class="deger" id="solD">0%</span></div>
   <div class="olcu"><span>SAĞ</span><div class="cubuk"><i id="sagC"></i></div><span class="deger" id="sagD">0%</span></div>
  </div>
  <div id="hiz"><button>Yavaş</button><button>Orta</button><button>Hızlı</button></div>
  <button id="dur">DUR<small>dokun: kilitle</small></button>
 </div>
</main>
<div id="bilgi"></div>
<div id="mesaj"><b>Rover kullanımda</b><span>Başka bir telefon sürüyor. Birazdan tekrar denenecek.</span></div>
<script>
(function () {
  "use strict";
  var SEND_MS = 50;            // the STM32 stops the rover after 300 ms of silence
  var LOST_MS = 1500;          // the bridge says something at least every 500 ms
  // What the STM32 reports: [short text, hint, colour]. Its numbers are those of state_t in stm32/logic/drive.h.
  var LET_GO = ["Çubuğu bırak", "Yarım saniye bırakınca sürebilirsin. Kumanda açıksa önce o sürer.", "bekle"];
  var STATES = [
    LET_GO,
    ["Kumanda sürüyor", "Telefon, kumanda kapanınca sürer.", "bekle"],
    ["Kumanda sürüyor", "Telefon, kumanda kapanınca sürer.", "bekle"],
    ["Otonom sürüyor", "Telefon, kumanda kapanınca sürer.", "bekle"],
    ["Sürebilirsin", "", "ok"],
    ["STOP'ta", "Kumandayı aç, STOP'u bırak ve çubukları yarım saniye ortada tut.", ""],
    LET_GO,
    ["Acil stop", "Araçtaki kırmızı düğmeyi çevirip aç, sonra çubuğu yarım saniye bırak.", ""]
  ];
  var PHONE_DRIVES = 4;
  var BATTERY_LOW = 10.2;      // volts under way, 3.4 a cell: time to go home

  var $ = function (id) { return document.getElementById(id); };
  var alan = $("alan"), topuz = $("topuz"), durBtn = $("dur"), speedButtons = $("hiz").children;
  var ws = null, driving = false, heard = 0, retry = null, busy = false;
  var throttle = 0, steering = 0, speed = 0, locked = false, finger = null;
  var report = null;           // {state, left, right, battery}; null until one arrives, "silent" if the STM32 does not talk

  /* ---- what the page shows ---- */
  function bar(name, value) {                               // value: -1000..1000
    var percent = Math.round(value / 10);
    $(name + "C").style.left = (percent >= 0 ? 50 : 50 + percent / 2) + "%";
    $(name + "C").style.width = Math.abs(percent) / 2 + "%";
    $(name + "D").textContent = percent + "%";
  }

  function show() {
    var text;
    if (!driving) text = busy ? ["Kullanımda", "", ""] : ["Bağlantı yok", "Telefon rover'ın Wi-Fi ağına bağlı mı?", ""];
    else if (report === "silent") text = ["STM32 susuyor", "Kartın beslemesine ve ESP32 ile arasındaki kabloya bak.", ""];
    else if (!report) text = ["Bağlanıyor…", "", "bekle"];
    else text = STATES[report.state] || ["Durum " + report.state, "", ""];
    var mine = driving && report && report.state === PHONE_DRIVES;
    if (mine && locked) text = ["DUR kilitli", "Sürmek için düğmeye yeniden dokun.", "bekle"];
    $("durum").className = text[2];
    $("durumYazi").textContent = text[0];
    $("bilgi").textContent = text[1];
    var volts = driving && report && report.battery;        // 0 when the car does not measure it
    $("pil").textContent = volts ? volts.toFixed(1).replace(".", ",") + " V" : "";
    $("pil").className = volts && volts < BATTERY_LOW ? "az" : "";
    $("mesaj").style.display = busy ? "flex" : "none";
    alan.classList.toggle("pasif", !mine || locked);
    bar("sol", driving && report && report.left || 0);
    bar("sag", driving && report && report.right || 0);
    $("oku").classList.toggle("yan", throttle > 100);
    $("oka").classList.toggle("yan", throttle < -100);
    $("okg").classList.toggle("yan", steering > 100);
    $("oks").classList.toggle("yan", steering < -100);
  }

  /* ---- connection ---- */
  function send() {
    // While something is still waiting to go out, a newer command would only queue up behind it.
    if (!driving || document.hidden || ws.readyState !== 1 || ws.bufferedAmount > 0) return;
    ws.send((locked ? "0,0" : throttle + "," + steering) + "," + speed);
  }

  function connect() {
    if (ws || document.hidden) return;
    var socket = ws = new WebSocket("ws://" + location.hostname + ":" + ((+location.port || 80) + 1) + "/");
    heard = Date.now();
    socket.onmessage = function (e) {
      if (socket !== ws) return;
      heard = Date.now();
      if (e.data === "OK") { driving = true; busy = false; report = null; send(); }
      else if (e.data === "BUSY") busy = true;
      else if (e.data === "-") report = "silent";
      else {
        var f = e.data.split(",");
        if (f[0] === "S") report = { state: +f[2], left: +f[3], right: +f[4], battery: f[7] / 1000 || 0 };
      }
      show();
    };
    socket.onclose = function () { if (socket === ws) disconnect(); };
  }

  // Does not wait for the browser to notice: on a lost network that can take a minute.
  function disconnect() {
    var old = ws;
    ws = null; driving = false; report = null;
    if (old) old.close();
    centre();
    clearTimeout(retry);
    retry = setTimeout(connect, busy ? 3000 : 1000);
  }

  setInterval(send, SEND_MS);
  setInterval(function () { if (ws && Date.now() - heard > LOST_MS) { busy = false; disconnect(); } }, 250);
  document.addEventListener("visibilitychange", function () { if (document.hidden) disconnect(); else connect(); });
  window.addEventListener("pagehide", disconnect);
  window.addEventListener("blur", centre);

  /* ---- stick ---- */
  function move(e) {
    var r = alan.getBoundingClientRect(), reach = (r.width - topuz.offsetWidth) / 2;
    var dx = e.clientX - r.left - r.width / 2, dy = e.clientY - r.top - r.height / 2;
    var far = Math.max(1, Math.sqrt(dx * dx + dy * dy) / reach);
    dx /= far; dy /= far;
    topuz.style.transform = "translate(" + dx + "px," + dy + "px)";
    steering = Math.round(dx / reach * 1000);               // right is positive
    throttle = Math.round(-dy / reach * 1000);              // up is forwards
    show();
  }

  function centre() {                                       // sent at once, not at the next tick
    finger = null; throttle = steering = 0;
    topuz.style.transform = "";
    alan.classList.remove("aktif");
    show();
    send();
  }

  alan.addEventListener("pointerdown", function (e) {
    e.preventDefault();
    finger = e.pointerId;
    alan.setPointerCapture(finger);
    alan.classList.add("aktif");
    move(e);
  });
  alan.addEventListener("pointermove", function (e) { if (e.pointerId === finger) move(e); });
  ["pointerup", "pointercancel", "lostpointercapture"].forEach(function (name) {
    alan.addEventListener(name, function (e) { if (e.pointerId === finger) centre(); });
  });

  /* ---- buttons ---- */
  durBtn.addEventListener("pointerdown", function (e) {
    e.preventDefault();
    locked = !locked;
    durBtn.className = locked ? "kilit" : "";
    durBtn.innerHTML = locked ? "KİLİTLİ<small>dokun: aç</small>" : "DUR<small>dokun: kilitle</small>";
    if (navigator.vibrate) navigator.vibrate(30);
    centre();                                               // the stick has to be taken again
  });

  function chooseSpeed(level) {
    speed = level;
    for (var i = 0; i < 3; i++) speedButtons[i].className = i === level ? "secili" : "";
  }
  [0, 1, 2].forEach(function (level) {
    speedButtons[level].addEventListener("pointerdown", function (e) { e.preventDefault(); chooseSpeed(level); });
  });

  document.addEventListener("contextmenu", function (e) { e.preventDefault(); });
  chooseSpeed(0);
  show();
  connect();
})();
</script>
</body></html>
)rawliteral";
