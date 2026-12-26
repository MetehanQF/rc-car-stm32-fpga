'use strict';
const { chromium } = require('playwright-core');
const [, , PASSWORD, PROGRAM, part, pictures] = process.argv; // PROGRAM: process number of drive.py
const PANEL = 'http://127.0.0.1:8291/', ROOM = 'http://127.0.0.1:8292';
let failed = 0;
const check = (what, good, seen) => { failed += !good; console.log(good ? 'ok  ' : 'FAIL', what, good ? '' : JSON.stringify(seen)); };
const room = async command => { await fetch(ROOM + '/command', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(command) }); };
const truth = async () => (await fetch(ROOM + '/state')).json();
const far = (a, b) => Math.hypot(a[0] - b[0], a[1] - b[1]);

(async () => {
  const browser = await chromium.launch({ executablePath: process.env.CHROME });
  const problems = [];
  async function open(options, view, from = browser) {
    const context = await from.newContext(options), page = await context.newPage();
    if (view) await page.addInitScript(v => localStorage.setItem('view', v), view);
    page.on('pageerror', e => problems.push(e.message));
    await page.goto(PANEL);
    return page;
  }
  const text = (page, id) => page.textContent('#' + id);
  const says = (page, title, ms = 8000) => page.waitForFunction(t => document.getElementById('title').textContent === t, title, { timeout: ms }).then(() => true, () => false);
  const shot = (page, name) => pictures && page.screenshot({ path: `${pictures}/${name}.png` });
  const fits = page => page.evaluate(() => document.documentElement.scrollWidth <= Math.min(innerWidth, screen.width));
  const inView = (page, selector) => page.evaluate(s => { const r = document.querySelector(s).getBoundingClientRect(); return r.top >= 0 && r.bottom <= innerHeight + 1 && r.width > 0; }, selector);

  async function done() {
    check('no script errors', !problems.length, problems);
    console.log(`${part}: ${failed} failed`);
    process.exit(failed ? 1 : 0);
  }

  if (part === '3d') {                                      // drawn without a graphics card it is slow, so it is small and alone
    const drawing = await chromium.launch({ executablePath: process.env.CHROME, args: ['--use-angle=swiftshader', '--enable-unsafe-swiftshader'] });
    const deep = await open({ viewport: { width: 400, height: 700 } }, '3d', drawing);
    await deep.fill('#password', PASSWORD);
    await deep.press('#password', 'Enter');
    await deep.waitForSelector('#stop');
    check('opens in 3D', await says(deep, 'Hazır', 20000) && await deep.isVisible('#world'), await text(deep, 'title'));
    await deep.waitForTimeout(1500);
    await shot(deep, 'solid');
    const floor = await deep.locator('#world').boundingBox(), middle = [floor.x + floor.width / 2, floor.y + floor.height / 2];
    await deep.mouse.move(...middle);
    await deep.mouse.down(); await deep.mouse.move(middle[0] + 60, middle[1] - 20, { steps: 3 }); await deep.mouse.up();
    check('dragging the 3D view chooses nothing', await deep.isVisible('#world') && !await deep.isVisible('#go'));
    await deep.mouse.wheel(0, 500);
    await deep.mouse.click(middle[0] + 20, middle[1] - 20);
    check('a touch on its floor does', await deep.isVisible('#go'));
    check('and means the spot under it', await deep.evaluate(() => {
      const p = Scene.pick(world.clientWidth / 2, world.clientHeight / 2);          // the picture's middle is the car itself
      return Math.hypot(p[0] - pose[0], p[1] - pose[1]) < 0.4;
    }));
    await shot(deep, 'solid-chosen');
    await deep.click('#flat');
    check('and back to the map from above', await deep.isVisible('#view') && !await deep.isVisible('#world'));
    return done();
  }

  // still pictures: gliding at 60 a second without a graphics card can hold up drive.py until the STM32 takes the car away
  const page = await open({ viewport: { width: 1280, height: 800 }, reducedMotion: 'reduce' });
  check('asks for the password', await page.isVisible('#password') && !await page.$('#stop'));
  await shot(page, 'login');
  await page.fill('#password', 'yanlış');
  await page.press('#password', 'Enter');
  await page.waitForFunction(() => document.getElementById('problem').textContent);
  check('says that it is wrong', await text(page, 'problem') === 'Parola yanlış.', await text(page, 'problem'));
  await page.fill('#password', PASSWORD);
  await page.press('#password', 'Enter');
  await page.waitForSelector('#stop');
  check('opens and gets ready', await says(page, 'Hazır', 15000), await text(page, 'title'));
  await page.waitForFunction(() => !document.getElementById('picture').hidden && document.getElementById('picture').naturalWidth === 480, null, { timeout: 8000 });
  check('shows the camera', !await page.isVisible('#noPicture'));
  check('shows the battery', await text(page, 'battery') === '11,8 V', await text(page, 'battery'));
  check('five distances', (await page.$$('#ranges span')).length === 5);

  const first = await page.getAttribute('#picture', 'src');
  await page.waitForTimeout(500);
  check('the picture moves on', await page.getAttribute('#picture', 'src') !== first);
  await page.click('#watch');
  await page.waitForTimeout(700);
  check('the camera can be switched off', !await page.isVisible('#picture') && await text(page, 'noPicture') === 'Kamera kapalı', await text(page, 'noPicture'));
  await page.waitForFunction(() => [...document.querySelectorAll('#parts div')].pop().textContent === 'Kamerakapalı', null, { timeout: 9000 }).then(() => check('and really stops on the car', true), () => check('and really stops on the car', false));
  await page.click('#watch');

  check('no slow 3D without a graphics card', await page.isVisible('#view') && !await page.isVisible('#views'));
  const map = await page.locator('#view').boundingBox();
  const point = [map.x + map.width * 0.62, map.y + map.height * 0.68];
  await page.mouse.click(...point);
  let start = (await truth()).pose;
  await page.waitForTimeout(1200);
  check('a touch alone does not send it off', await page.isVisible('#go') && far((await truth()).pose, start) < 0.01);
  await shot(page, 'chosen');
  await page.click('#never');
  check('and can be taken back', !await page.isVisible('#go'));
  await page.mouse.click(...point);
  await page.click('#go');
  check('drives to a goal', await says(page, 'Hedefe gidiyor'));
  await page.waitForTimeout(3500);
  await shot(page, 'driving');
  start = (await truth()).pose;
  await page.click('#stop');
  await page.waitForTimeout(1000);
  const stopped = (await truth()).pose;
  await page.waitForTimeout(1000);
  check('DUR stops it', far(start, stopped) < 0.25 && far((await truth()).pose, stopped) < 0.01, [start, stopped]);
  check('and says so', await says(page, 'Hazır'), await text(page, 'title'));

  await page.mouse.click(...point);
  await page.click('#go');
  await page.waitForTimeout(1500);
  await room({ do: 'emergency', on: true });
  check('shows the emergency stop', await says(page, 'Acil stop basılı'), await text(page, 'title'));
  await shot(page, 'emergency');
  await room({ do: 'emergency', on: false });
  check('waits for the switch', await says(page, 'Kumanda sürüyor'), await text(page, 'title'));
  await room({ do: 'set', name: 'auto', value: false });
  await page.waitForTimeout(700);
  await room({ do: 'set', name: 'auto', value: true });
  check('goes on and arrives', await says(page, 'Hedefe ulaştı', 40000), await text(page, 'title'));
  check('without touching anything', (await truth()).collisions === 0);

  await room({ do: 'break', name: '2', on: true });
  check('names a broken sensor', await says(page, 'Mesafe sensörü çalışmıyor') && (await page.textContent('#ranges span:nth-child(3)')) === 'bozuk', await page.textContent('#ranges'));
  await room({ do: 'break', name: '2', on: false });
  await room({ do: 'battery', value: 10.0 });
  await page.waitForFunction(() => document.getElementById('power').className === 'power low', null, { timeout: 3000 }).then(() => check('warns of a low battery', true), () => check('warns of a low battery', false));
  check('the log is filled', (await page.$$('#events li')).length > 6);
  check('nothing sticks out', await fits(page) && await inView(page, '#stop'));
  check('nor any words', await page.evaluate(() => [...document.querySelectorAll('.side dt, .side dd, .status h2, .status p, .who span')].every(e => e.scrollWidth <= e.clientWidth + 1 || !e.clientWidth || getComputedStyle(e).clipPath !== 'none')));

  const phone = await open({ viewport: { width: 360, height: 700 }, isMobile: true, hasTouch: true, deviceScaleFactor: 2 });
  await phone.fill('#password', PASSWORD);
  await phone.tap('button');
  await phone.waitForSelector('#stop');
  await phone.waitForTimeout(1500);
  check('fits a phone', await fits(phone) && await inView(phone, '#stop') && await inView(phone, '#speed'));
  await shot(phone, 'phone');
  const fingers = await phone.context().newCDPSession(phone);
  const swipe = async (x, y0, y1) => {
    const touch = (type, y) => fingers.send('Input.dispatchTouchEvent', { type, touchPoints: type === 'touchEnd' ? [] : [{ x, y }] });
    await touch('touchStart', y0);
    for (let i = 1; i <= 8; i++) { await touch('touchMove', y0 + (y1 - y0) * i / 8); await phone.waitForTimeout(16); }
    await touch('touchEnd');
    await phone.waitForTimeout(450);
  };
  const box = await phone.locator('.map').boundingBox(), grip = async () => { const g = await phone.locator('#grip').boundingBox(); return g.y + g.height / 2; };
  const still = () => phone.evaluate(() => scrollY === 0 && document.querySelector('.status').getBoundingClientRect().top === 0);
  await swipe(120, box.y + 150, box.y + 30);
  check('a finger on the map does not move the page', await still() && !await phone.isVisible('#go'));
  await swipe(180, await grip(), 150);
  check('the details are pulled up', await phone.evaluate(() => sheet.classList.contains('open')) && await inView(phone, '#watch') && await still());
  await phone.evaluate(() => { sheet.scrollTop = 9999; });
  await phone.waitForTimeout(200);
  const covered = await phone.evaluate(() => document.querySelector('#forget').getBoundingClientRect().bottom <= document.querySelector('.stopbar').getBoundingClientRect().top + 1);
  check('to their end, with DUR in reach', covered && await inView(phone, '#forget') && await inView(phone, '#stop'));
  await shot(phone, 'phone2');
  await swipe(180, await grip(), 560);
  check('and pushed down again', !await phone.evaluate(() => sheet.classList.contains('open')) && await still());
  await phone.tap('#grip');
  await phone.waitForTimeout(400);
  check('or opened with a touch', await phone.evaluate(() => sheet.classList.contains('open')));

  process.kill(+PROGRAM, 'SIGSTOP');
  await page.waitForFunction(() => !document.getElementById('offline').hidden, null, { timeout: 9000 }).then(() => check('notices a lost connection', true), () => check('notices a lost connection', false));
  check('and does not show the old state', await text(page, 'title') === 'Bağlantı yok', await text(page, 'title'));
  await shot(page, 'offline');
  process.kill(+PROGRAM, 'SIGCONT');
  await page.waitForFunction(() => document.getElementById('offline').hidden, null, { timeout: 15000 }).then(() => check('and comes back', true), () => check('and comes back', false));
  await page.click('#logout');
  await page.waitForSelector('#password');
  check('logs out', true);
  await done();
})().catch(e => { console.log('FAIL', e.message); process.exit(1); });
