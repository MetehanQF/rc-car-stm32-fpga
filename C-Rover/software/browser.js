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
    page.on('pageerror', e => problems.push(e.message + (e.stack || '').split('\n')[1]));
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

  if (part === 'line' || part === 'lane') {
    const page = await open({ viewport: { width: 1280, height: 900 }, reducedMotion: 'reduce' });
    await page.fill('#password', PASSWORD);
    await page.press('#password', 'Enter');
    await page.waitForSelector('#stop');
    const until = (what, f, arg, ms = 8000) => page.waitForFunction(f, arg, { timeout: ms }).then(() => check(what, true), () => check(what, false));
    await until('offers both ways to go, and what the eyes see', () => s && s.eyes && !$('following').hidden && !$('alongLine').hidden && !$('inLane').hidden && $('eyes').children.length === 8, null, 15000);
    await until('and is ready', () => s.autonomy === 'idle' && !s.hindrance);
    if (part === 'line') {
      check('the darkest eye is where the line is', await page.evaluate(() => {
        const e = [...$('eyes').children].map(x => parseFloat(x.style.filter.slice(11))), k = e.indexOf(Math.min(...e));
        return Math.max(...e) > 0.8 && e[k] < 0.4 && k > 0 && k < 7;
      }));
      await page.click('#alongLine');
      check('follows the line', await says(page, 'Çizgiyi izliyor'));
      const from = (await truth()).pose;
      await page.waitForTimeout(4000);
      check('and really goes', far((await truth()).pose, from) > 0.3 && await page.getAttribute('#alongLine', 'aria-pressed') === 'true', from);
      await shot(page, 'line');
      await room({ do: 'box', gap: 0.35, low: false });
      check('waits for something on it', await says(page, 'Bekliyor', 9000), [await text(page, 'title'), await page.evaluate(() => [s.autonomy, s.follow, s.hindrance, s.speed])]);
      check('without touching it', (await truth()).collisions === 0);
    } else {
      await page.click('#alongLine');
      await until('refuses where no line is under it', () => $('hint').textContent.includes('altında çizgi yok') && !$('hint').hidden);
      await page.fill('#laneWidth', '30');
      await page.click('#inLane');
      await until('and a lane it does not fit into', () => $('hint').textContent.includes('38 ile 90'));
      await page.fill('#laneWidth', '53');
      await page.click('#inLane');
      check('drives in the lane', await says(page, 'Şeritte gidiyor'));
      const from = (await truth()).pose;
      await page.waitForTimeout(6000);
      check('and really goes', far((await truth()).pose, from) > 0.4, from);
      check('with its way in the picture', await page.evaluate(() => { const c = $('ahead'); return c.getContext('2d').getImageData(0, 0, c.width, c.height).data.some(v => v > 0); }));
      await shot(page, 'lane');
      await page.click('#watch');
      await page.waitForTimeout(7000);
      check('also when nobody looks at the camera', await page.evaluate(() => s.autonomy === 'following' && !s.follow.held && s.speed > 0.05), await page.evaluate(() => [s.autonomy, s.follow]));
    }
    await page.click('#stop');
    check('DUR ends it', await says(page, 'Hazır'));
    await page.waitForTimeout(700);
    check('at once', await page.evaluate(() => s.speed < 0.03 && !s.follow && s.goal === null));
    await done();
  }

  if (part === 'house') {
    const page = await open({ viewport: { width: 1280, height: 800 }, reducedMotion: 'reduce' });
    await page.fill('#password', PASSWORD);
    await page.press('#password', 'Enter');
    await page.waitForSelector('#stop');
    const until = (what, f, arg, ms = 8000) => page.waitForFunction(f, arg, { timeout: ms }).then(() => check(what, true), () => check(what, false));
    await until('finds itself and shows the names', () => s && s.house && [...document.querySelectorAll('#labels span:not([hidden])')].some(e => e.textContent === 'Mutfak'), null, 25000);
    await until('and draws its map', () => !!areas && tints.length === 5 && !!eye);
    check('with floor where the places are, and walls round them', await page.evaluate(() => {
      const c = document.createElement('canvas').getContext('2d'), within = (a, x, y) => c.isPointInPath(a.path, x, y);
      return home.places.every(p => within(areas.floor, p.x, p.y) && !within(areas.wall, p.x, p.y) && tints.some(t => within(t, p.x, p.y)))
        && [0, 1, 2, 3].every(k => { for (let r = 0; r < 20; r += 0.02) if (within(areas.wall, r * Math.cos(k * 1.5708 + tilt), r * Math.sin(k * 1.5708 + tilt))) return true; return false; });
    }));
    await page.waitForTimeout(400);
    const map = await page.locator('#view').boundingBox(), middle = [map.x + map.width / 2, map.y + map.height / 2], look = () => page.evaluate(() => ({ ...eye }));
    const whole = await look();
    await page.mouse.move(...middle);
    await page.mouse.wheel(0, -500);
    await page.waitForTimeout(200);
    const near = await look();
    await page.mouse.down(); await page.mouse.move(middle[0] + 80, middle[1] + 30, { steps: 4 }); await page.mouse.up();
    await page.waitForTimeout(200);
    const moved = await look();
    check('the map comes nearer and can be moved', near.k > 1.8 * whole.k && Math.abs(moved.left - near.left - 80) < 2 && Math.abs(moved.top - near.top - 30) < 2 && !await page.isVisible('#go'), [whole, near, moved]);
    await shot(page, 'near');
    await page.click('#follow');
    await page.waitForTimeout(300);
    check('follows the car', await page.evaluate(() => { const p = turn(pose, -tilt); return Math.hypot(eye.left - eye.k * p[1] - canvas.clientWidth / 2, eye.top - eye.k * p[0] - canvas.clientHeight / 2) < 3; }));
    await page.click('#whole');
    await page.waitForTimeout(300);
    check('and shows all of it again', Math.abs((await look()).k - whole.k) < 0.5);
    const label = await page.locator('#labels span', { hasText: 'Mutfak' }).boundingBox();
    await page.mouse.click(label.x + label.width / 2, label.y + label.height / 2);
    check('a touch on a name means that place', await text(page, 'where') === 'Mutfak' && await page.isVisible('#go'));
    await page.click('#never');

    // a spot so many metres ahead and to the left of the car, on the screen
    const spot = (ahead, left) => page.evaluate(([a, l]) => {
      const c = Math.cos(pose[2]), n = Math.sin(pose[2]), r = canvas.getBoundingClientRect(), [u, v] = turn([pose[0] + a * c - l * n, pose[1] + a * n + l * c], -tilt);
      return [r.left + eye.left - eye.k * v, r.top + eye.top - eye.k * u];
    }, [ahead, left]);
    await page.mouse.click(...await spot(1.4, 0));
    await page.click('#nameIt');
    await page.fill('#newName', 'Kapı önü');
    await page.press('#newName', 'Enter');
    await until('a place gets a name', () => home.places.some(p => p.name === 'Kapı önü') && $('naming').hidden);

    await page.click('#tab-house');
    await page.click('#fence');
    const [a, b] = [await spot(4, 0.4), await spot(4.8, -0.4)];
    await page.mouse.move(...a); await page.mouse.down(); await page.mouse.move(...b, { steps: 4 }); await page.mouse.up();
    await shot(page, 'fence');
    await page.click('#fenceSave');
    await until('a forbidden area is drawn', () => home.zones.length === 1 && document.querySelectorAll('#zones li').length === 1);
    await page.mouse.click(...await spot(4.4, 0));
    await page.click('#go');
    await until('and refuses a goal in it', () => $('hint').textContent.includes('yasak bölge') && !$('hint').hidden);

    page.on('dialog', d => d.accept());
    await page.click('#tourChips button:has-text("Mutfak")');
    await page.fill('#planAt', '03:15');
    await page.click('#planGo');
    await until('a tour is planned', () => home.plans.length === 1 && home.plans[0].at === '03:15' && home.plans[0].days.length === 5 && document.querySelector('#plans li b').textContent === '03:15, Pzt Sal Çar Per Cum');
    await page.check('#lowHome');
    await until('and coming home when the battery is low', () => home.back_when_low === true);
    await shot(page, 'plans');
    await page.click('#plans button');
    await until('a plan can be dropped', () => home.plans.length === 0);

    await page.click('#tourChips button:has-text("Kapı önü")');
    await page.check('#tourPhotos');
    await page.click('#tourGo');
    check('a tour begins', await says(page, 'Hedefe gidiyor') && await page.isVisible('#stops'));
    await page.waitForTimeout(2500);
    await shot(page, 'tour');
    await page.click('#big');
    await page.waitForTimeout(600);
    check('the camera takes the place of the map', await page.evaluate(() => $('main').contains($('picture')) && $('cameraBox').contains($('view')) && $('picture').clientWidth > 800) && await page.isVisible('#stop'));
    check('with the way drawn into it', await page.evaluate(() => { const c = $('ahead'); return c.getContext('2d').getImageData(0, 0, c.width, c.height).data.some(v => v > 0); }));
    await shot(page, 'camera');
    await page.click('#mapBack');
    await until('the tour ends at home', () => s.tour && s.tour.over && s.tour.stops.every(x => x.state === 'there'), null, 60000);
    await until('and says how the drive was', () => !$('summary').hidden, null, 12000);
    await shot(page, 'summary');
    await page.click('#tab-house');
    await until('with a photo', () => [...document.querySelectorAll('#photos img')].some(i => i.naturalWidth === 480));
    await page.click('#photos button');
    check('that can be looked at', await page.isVisible('#photoBig'));
    await page.click('#photoClose');

    await page.click('#tab-past');
    await page.click('#drives button');
    await until('a drive is played again', () => replay && replay.i > 5 && pose && $('main').classList.contains('old'));
    await page.evaluate(() => { $('seek').value = 400; $('seek').dispatchEvent(new Event('input')); });
    await page.waitForTimeout(500);
    check('any moment of it', await page.evaluate(() => Math.hypot(pose[0] - s.pose[0], pose[1] - s.pose[1]) > 0.3 && !replay.playing && !!areas) && await page.isVisible('#stop'));
    await shot(page, 'replay');
    await page.mouse.click(...middle);
    check('and nobody sends the car off meanwhile', !await page.isVisible('#go'));
    await page.click('#replayEnd');
    await page.waitForTimeout(700);
    check('then it is now again', await page.evaluate(() => !replay && Math.hypot(pose[0] - s.pose[0], pose[1] - s.pose[1]) < 0.05 && !!areas));

    await page.click('#tab-car');
    const [file] = await Promise.all([page.waitForEvent('download'), page.click('#takeOut')]);
    check('gives the house out as a file', /^ev-.*\.rover$/.test(file.suggestedFilename()), file.suggestedFilename());
    await page.setInputFiles('#houseFile', { name: 'x.rover', mimeType: 'application/octet-stream', buffer: Buffer.from('nothing') });
    await until('refuses any other', () => $('hint').textContent.includes('ev yedeği değil'));
    await page.setInputFiles('#houseFile', await file.path());
    await until('and takes it back', () => s.place === 'searching', null, 12000);
    await until('finding itself in it', () => s.place === 'found' && home.places.some(p => p.name === 'Kapı önü') && !!areas, null, 30000);
    await page.fill('#measures [name=wheel]', '104');
    await page.click('#measures button');
    await page.waitForTimeout(6000);
    await until('starts again with a new measure, still logged in', () => s && s.house && $('offline').hidden && Math.abs(shape.fastest - Math.PI * 0.104 * 1.1) < 1e-6, null, 30000);
    check('and knows the places', await page.evaluate(() => home.places.some(p => p.name === 'Kapı önü') && home.zones.length === 1));
    check('nothing sticks out', await fits(page) && await inView(page, '#stop'));
    return done();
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
  check('shows the battery', await text(page, 'battery') === '%68' && await text(page, 'volts') === '11,8 V', await text(page, 'battery'));
  check('five distances', (await page.$$('#ranges span')).length === 5);

  const first = await page.getAttribute('#picture', 'src');
  await page.waitForTimeout(500);
  check('the picture moves on', await page.getAttribute('#picture', 'src') !== first);
  await page.click('#watch');
  await page.waitForTimeout(700);
  check('the camera can be switched off', !await page.isVisible('#picture') && await text(page, 'noPicture') === 'Kamera kapalı', await text(page, 'noPicture'));
  await page.waitForFunction(() => [...document.querySelectorAll('#checks li')].some(e => e.textContent.startsWith('KameraKimse izlemediği')), null, { timeout: 9000 }).then(() => check('and really stops on the car', true), () => check('and really stops on the car', false));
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
  await page.click('#ready');
  check('the check names what is wrong', await page.isVisible('#checks') && ['wait', 'bad'].includes(await page.$eval('#checks li:nth-child(4)', e => e.className)), await text(page, 'checks'));
  await page.click('#tab-drive');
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
  await phone.tap('#tab-car');
  await phone.waitForTimeout(300);
  await phone.evaluate(() => { sheet.scrollTop = 9999; });
  await phone.waitForTimeout(200);
  const covered = await phone.evaluate(() => document.querySelector('#forget').getBoundingClientRect().bottom <= document.querySelector('.stopbar').getBoundingClientRect().top + 1);
  check('to their end, with DUR in reach', covered && await inView(phone, '#forget') && await inView(phone, '#stop'));
  await shot(phone, 'phone2');
  await swipe(180, await grip(), 560);
  check('and pushed down again', !await phone.evaluate(() => sheet.classList.contains('open')) && await still());
  check('to the page about driving', await phone.isVisible('#speed'));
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
