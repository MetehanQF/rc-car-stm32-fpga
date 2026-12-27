'use strict';
/* Runs on the phone even when the panel is closed. A push says only that there is something; what, it asks the car. */
const NEWS = {
  autonomy: { arrived: 'Hedefe ulaştı.', unreachable: 'Hedefe giden bir yol bulamadı.', stuck: 'Sıkıştı ve durdu.', lost: 'Yerini kaybetti.', off_track: 'Çizgi bitti, durdu.' },
  tour: { done: 'Turu bitirdi.', missed: 'Turu bitirdi, bazı yerlere ulaşamadı.' },
  plan: { missed: 'Planlı turu atladı.', low: 'Bataryası azaldı, eve dönüyor.' },
  battery: { low: 'Bataryası azaldı.', empty: 'Bataryası bitmek üzere.' },
  hindrance: {
    stm32_missing: 'Durdu: STM32 bağlı değil.', stm32_silent: 'Durdu: STM32 susuyor.', emergency: 'Durdu: acil stop basılı.', stopped: 'Durdu: kumandada STOP basılı.',
    lidar: 'Durdu: LiDAR çalışmıyor.', gyro: 'Durdu: jiroskop susuyor.', ranges: 'Durdu: mesafe sensörü çalışmıyor.', no_link: 'Durdu: kumanda bağlı değil.',
  },
};
self.addEventListener('install', () => self.skipWaiting());
self.addEventListener('activate', e => e.waitUntil(clients.claim()));
self.addEventListener('push', e => e.waitUntil((async () => {
  let text = 'Araçtan haber var. Görmek için paneli aç.', when = Date.now();
  try {
    const news = await (await fetch('/news', { signal: AbortSignal.timeout(8000) })).json();
    if (news.what) { text = (NEWS[news.what] || {})[news.value] || 'Durdu, kumanda bekliyor.'; when = news.when * 1000; }
  } catch { /* logged out, or the car is away */ }
  const open = await clients.matchAll({ type: 'window' });
  if (open.some(c => c.visibilityState === 'visible')) return;                 // it is on the screen already
  await registration.showNotification('C-Rover', { body: text, icon: '/files/icon-192.png', tag: 'rover', renotify: true, timestamp: when });
})()));
self.addEventListener('notificationclick', e => {
  e.notification.close();
  e.waitUntil(clients.matchAll({ type: 'window' }).then(open => open.length ? open[0].focus() : clients.openWindow('/')));
});
