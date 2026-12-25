// Started by page.py, which is the car.
const { chromium } = require('playwright-core');
const [port, folder] = process.argv.slice(2);
const answers = require('readline').createInterface({ input: process.stdin })[Symbol.asyncIterator]();
const car = async (ask = {}) => { console.log(JSON.stringify(ask)); return JSON.parse((await answers.next()).value); };
const sleep = ms => new Promise(r => setTimeout(r, ms));

let failed = 0;
const check = (what, good, seen) => { if (!good) failed++; console.log(good ? 'ok  ' : 'FAIL', what, good ? '' : JSON.stringify(seen)); };

(async () => {
  const browser = await chromium.launch({ executablePath: process.env.CHROME });
  const errors = [];
  async function open(width, height) {
    const context = await browser.newContext({ viewport: { width, height }, hasTouch: true, isMobile: true, deviceScaleFactor: 2 });
    const page = await context.newPage();
    page.on('pageerror', e => errors.push(e.message));
    await page.goto(`http://127.0.0.1:${port}/`);
    const cdp = await context.newCDPSession(page);
    const box = await page.locator('#alan').boundingBox();
    const at = (x, y) => [{ x: box.x + box.width * (0.5 + x / 2), y: box.y + box.height * (0.5 - y / 2) }];   // -1..1, up is positive
    return {
      page, context, box,
      touch: (x, y) => cdp.send('Input.dispatchTouchEvent', { type: 'touchStart', touchPoints: at(x * 0.9, y * 0.9) }),
      move: (x, y) => cdp.send('Input.dispatchTouchEvent', { type: 'touchMove', touchPoints: at(x, y) }),
      release: () => cdp.send('Input.dispatchTouchEvent', { type: 'touchEnd', touchPoints: [] }),
      status: () => page.textContent('#durumYazi'),
      hint: () => page.textContent('#bilgi'),
      says: (text, ms = 6000) => page.waitForFunction(t => document.getElementById('durumYazi').textContent === t, text, { timeout: ms }).then(() => true, () => false),
      shot: name => folder && page.screenshot({ path: `${folder}/${name}.png` }),
      fits: () => page.evaluate(() => ['alan', 'hiz', 'dur', 'bilgi', 'durum'].every(id => {
        const r = document.getElementById(id).getBoundingClientRect();
        return r.left >= 0 && r.top >= 0 && r.right <= innerWidth && r.bottom <= innerHeight;
      }) && (() => {                                      // and nothing on top of anything else
        const r = ['alan', 'hiz', 'dur', 'bilgi', 'durum'].map(id => document.getElementById(id).getBoundingClientRect());
        return r.every((a, i) => r.every((b, j) => i >= j || a.right <= b.left + 1 || b.right <= a.left + 1 || a.bottom <= b.top + 1 || b.bottom <= a.top + 1));
      })()),
    };
  }
  const equal = (a, b) => JSON.stringify(a) === JSON.stringify(b);

  const phone = await open(390, 844);
  check('ready to drive', await phone.says('Sürebilirsin'), await phone.status());
  check('fits an upright phone', await phone.fits());
  const battery = () => phone.page.evaluate(() => { const p = document.getElementById('pil'); return [p.textContent, p.className]; });
  const place = () => phone.page.evaluate(() => { const r = document.getElementById('alan').getBoundingClientRect(); return [r.x, r.y]; });
  const before = await place();
  check('no battery shown while it is not measured', equal(await battery(), ['', '']), await battery());
  await car({ battery: 11940 });
  await sleep(300);
  check('shows the battery', equal(await battery(), ['11,9 V', '']), await battery());
  check('which moves nothing', equal(await place(), before) && await phone.fits(), await place());
  await car({ battery: 10100 });
  await sleep(300);
  check('marks a low one', equal(await battery(), ['10,1 V', 'az']), await battery());
  await car({ battery: 11940 });
  await phone.touch(0, 1);
  await sleep(500);
  let c = await car();
  check('up is forwards, 30 % at first', equal(c.wheels, [300, 300]), c.wheels);
  check('the page shows what the wheels do', await phone.page.textContent('#solD') === '30%', await phone.page.textContent('#solD'));
  await phone.shot('drive');
  const rate = (await car()).wire.length;
  await sleep(1000);
  const lines = (await car()).wire.length;
  check('about 20 commands a second', lines >= 17 && lines <= 22, [rate, lines]);
  await phone.move(1, 0);
  await sleep(600);
  c = await car();
  check('right turns right', c.wheels[0] > 290 && c.wheels[1] < -290, c.wheels);
  await phone.move(0, -1);
  await sleep(600);
  c = await car();
  check('down is backwards', equal(c.wheels, [-300, -300]), c.wheels);
  await phone.move(5, 5);
  await sleep(600);
  c = await car();
  check('a finger outside the circle stays within range', c.wheels[0] === 300 && c.state === 4, c);
  await phone.release();
  c = await car({ until_stopped: true });
  check('letting go stops it (ms)', c.took < 250, c.took);
  console.log('     let go to standstill:', c.took, 'ms');

  await phone.page.tap('#hiz button:nth-child(3)');
  await phone.touch(0, 1);
  await sleep(700);
  c = await car();
  check('fast is 100 %', equal(c.wheels, [1000, 1000]), c.wheels);
  await phone.page.evaluate(() => document.getElementById('dur').dispatchEvent(new PointerEvent('pointerdown', { pointerId: 99, bubbles: true, cancelable: true })));
  c = await car({ until_stopped: true });
  check('DUR stops it with the finger still on the stick', c.took < 300, c.took);
  await phone.move(0, 0.9);
  await sleep(500);
  c = await car();
  check('and holds', equal(c.wheels, [0, 0]) && await phone.status() === 'DUR kilitli', c);
  await phone.shot('locked');
  await phone.release();
  await phone.page.tap('#dur');
  await sleep(300);
  check('unlocking does not move it', equal((await car()).wheels, [0, 0]));

  await phone.touch(0, 1);
  await sleep(500);
  await car({ emergency: true });
  check('shows the emergency stop', await phone.says('Acil stop'), await phone.status());
  await car({ emergency: false });
  check('asks to let go', await phone.says('Çubuğu bırak'), await phone.status());
  const now = await phone.page.locator('#alan').boundingBox();
  check('the stick stays put under the finger when the text changes', equal(now, phone.box), [now, phone.box]);
  await phone.shot('letgo');
  await sleep(1000);
  check('does not set off while the stick is held', equal((await car()).wheels, [0, 0]));
  await phone.release();
  check('drives again after that', await phone.says('Sürebilirsin'));

  await car({ controller: {} });
  check('shows that the controller drives', await phone.says('Kumanda sürüyor'), await phone.status());
  await car({ controller: { stop: true } });
  await sleep(300);
  await car({ controller: null });
  await sleep(2000);
  check('shows a STOP left on', await phone.says("STOP'ta"), await phone.status());
  await car({ controller: {} });
  await sleep(1000);
  await car({ controller: null });
  check('and its end', await phone.says('Sürebilirsin'), await phone.status());

  await car({ stm32: false });
  check('shows a silent STM32', await phone.says('STM32 susuyor'), await phone.status());
  await car({ stm32: true });
  check('and its return', await phone.says('Sürebilirsin'), await phone.status());

  const other = await open(844, 390);
  await other.page.waitForFunction(() => document.getElementById('mesaj').style.display === 'flex');
  check('a second phone is told to wait', true);
  await other.shot('busy');
  check('the first still drives', await phone.status() === 'Sürebilirsin', await phone.status());

  // The network goes away while driving: nothing arrives, and nobody closes the connection.
  await phone.touch(0, 1);
  await sleep(600);
  check('driving', (await car()).wheels[0] === 1000);
  c = await car({ frozen: true, until_stopped: true });
  check('losing the network stops it (ms)', c.took < 500, c.took);
  console.log('     network lost to standstill:', c.took, 'ms');
  check('the page notices', await phone.says('Bağlantı yok', 3000), await phone.status());
  await phone.shot('lost');
  await other.context.close();
  await car({ frozen: false });
  await phone.release();
  check('and comes back by itself', await phone.says('Sürebilirsin'), await phone.status());

  // Another tab in front: the page has to go quiet.
  await phone.touch(0, 1);
  await sleep(600);
  await phone.page.evaluate(() => {
    Object.defineProperty(document, 'hidden', { value: true, configurable: true });
    document.dispatchEvent(new Event('visibilitychange'));
  });
  c = await car({ until_stopped: true });
  check('hiding the page stops it (ms)', c.took < 500, c.took);
  await sleep(1500);
  await car();
  await sleep(300);
  c = await car();
  check('a hidden page sends nothing and frees its place', c.wire.length === 0 && c.phones === 0, c);
  const second = await open(844, 390);
  check('so another phone can drive', await second.says('Sürebilirsin'), await second.status());
  check('fits a phone on its side', await second.fits());
  await second.shot('side');
  const small = await open(320, 568);
  check('fits a small phone', await small.fits());
  const low = await open(667, 325);
  check('fits a small phone on its side', await low.fits());
  await low.page.evaluate(() => { document.getElementById('mesaj').style.display = 'none'; });
  await low.shot('low');
  check('no script errors', errors.length === 0, errors);
  await browser.close();
  console.log(failed, 'failed');
  process.exit(failed ? 1 : 0);
})().catch(e => { console.log('FAIL', e.message); process.exit(1); });
