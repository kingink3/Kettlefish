import assert from 'node:assert/strict';
import { readFile } from 'node:fs/promises';
import { chromium, devices, webkit } from 'playwright';
import { preview } from 'vite';

const server = await preview({ base: '/Kettlefish/', preview: { host: '127.0.0.1', port: 0 } });
const { port } = server.httpServer.address();
const origin = 'http://127.0.0.1:' + port;
const url = origin + '/Kettlefish/';

async function checkText(locator, mobile) {
  const { foreground, background, fontSize } = await locator.evaluate((node) => {
    const css = getComputedStyle(node);
    let background = 'transparent';
    for (let element = node; element; element = element.parentElement) {
      const color = getComputedStyle(element).backgroundColor;
      if (color.startsWith('rgb(')) {
        background = color;
        break;
      }
    }
    return { foreground: css.color, background, fontSize: parseFloat(css.fontSize) };
  });
  function luminance(color) {
    const channels = color.match(/[\d.]+/g).map((value) => {
      const channel = Number(value) / 255;
      return channel <= 0.04045 ? channel / 12.92 : ((channel + 0.055) / 1.055) ** 2.4;
    });
    return channels[0] * 0.2126 + channels[1] * 0.7152 + channels[2] * 0.0722;
  }
  assert.notEqual(background, 'transparent');
  const tones = [luminance(foreground), luminance(background)].sort((a, b) => a - b);
  const ratio = (tones[1] + 0.05) / (tones[0] + 0.05);
  assert(ratio >= 4.5, 'Contrast ' + ratio.toFixed(2) + ': ' + foreground + ' on ' + background);
  if (mobile) assert(fontSize >= 18, 'Font size ' + fontSize + ' on ' + locator);
}

async function run(browserType, context, width, height, useCheck) {
  const browser = await browserType.launch();
  try {
    const page = await browser.newPage({ ...context, viewport: { width, height }, reducedMotion: 'reduce' });
    page.setDefaultTimeout(6000);
    const errors = [];
    const mobile = width === 390;
    page.on('pageerror', (error) => errors.push(String(error)));
    page.on('request', (request) => {
      if (!request.url().startsWith(origin + '/')) errors.push('Unexpected network request: ' + request.url());
    });
    page.on('response', (response) => {
      if (response.status() >= 400) errors.push('HTTP ' + response.status() + ': ' + response.url());
    });

    const button = (name) => page.getByRole('button', { name, exact: typeof name === 'string' });
    const menu = page.locator('#scene-menu');
    const menuTrigger = button('Menu');
    async function sceneAction(name) {
      await menuTrigger.click();
      await menu.getByRole('button', { name, exact: true }).click();
      await menu.waitFor({ state: 'hidden' });
    }
    const line = page.locator('#dialogue-text');
    const next = () => button('Advance dialogue').click();
    const choice = (name) => page.locator('#choices').getByRole('button', { name });
    const checkWidth = async () => assert.equal(await page.evaluate(() => document.documentElement.scrollWidth), width);
    async function advanceUntil(target) {
      for (let step = 0; step < 20; step++) {
        if (await target.isVisible()) return;
        await next();
      }
      assert.fail('Did not reach ' + target);
    }

    await page.goto(url);
    await checkText(page.locator('#game-title'), mobile);
    await checkText(button('New game'), mobile);
    await button('New game').click();
    await page.getByRole('textbox', { name: 'What should the team call you?' }).fill('Alex');
    await checkText(page.getByText(/Includes optional romance/), mobile);
    await button('Begin').click();
    await page.locator('#card-heading').waitFor();
    assert.equal(await page.locator('#card-heading').textContent(), 'First shift');
    if (useCheck) await page.emulateMedia({ reducedMotion: 'no-preference' });
    await page.locator('#card-advance').click();
    if (useCheck) {
      await next();
      assert.match(await line.textContent(), /last of the overnight alerts/);
      await page.emulateMedia({ reducedMotion: 'reduce' });
    }
    await page.locator('#background img.shown').waitFor();
    await page.locator('#cast .left img.shown').waitFor();
    assert.equal(await page.locator('#cast .left img.shown').evaluate((img) => getComputedStyle(img).transitionDuration), '0s');
    await checkText(line, mobile);
    await checkWidth();
    const bounds = async (selector) => {
      const box = await page.locator(selector).boundingBox();
      assert(box && box.width > 0 && box.height > 0, selector + ' must be visible');
      return box;
    };
    const hud = await bounds('.hud');
    const burger = await bounds('#menu-trigger');
    const role = await bounds('.career');
    const meters = await bounds('.wellbeing');
    assert.equal(burger.width, 44);
    assert.equal(burger.height, 44);
    if (mobile) assert(hud.height <= 48, 'HUD height: ' + hud.height);
    assert(role.x + role.width <= meters.x && meters.x + meters.width <= burger.x, 'HUD controls must share a row');
    for (const control of [burger, role, meters]) {
      assert(control.y >= hud.y && control.y + control.height <= hud.y + hud.height);
    }
    assert.match(await page.locator('#chapter').textContent(), /^Ch \d+ · \d+\.\d+$/);
    assert.equal(await page.locator('#wellbeing').textContent(), 'ϟ▲✦');
    for (const [id, label] of [['energy', 'Energy'], ['burnout', 'Burnout'], ['motivation', 'Motivation']]) {
      assert.match(await page.locator('#wellbeing .' + id).getAttribute('title'), new RegExp('^' + label + ' [0-9]+ / 100'));
    }

    await menuTrigger.click();
    await menu.waitFor();
    assert.equal(await menuTrigger.getAttribute('aria-expanded'), 'true');
    await page.keyboard.press('Escape');
    await menu.waitFor({ state: 'hidden' });
    await page.waitForFunction(() => document.querySelector('#menu-trigger').getAttribute('aria-expanded') === 'false');
    await sceneAction('Status');
    await page.locator('#status-sheet').getByRole('button', { name: 'Close' }).click();

    await button('Open status sheet').click();
    const status = page.locator('#status-sheet');
    await status.getByRole('heading', { name: 'Status sheet' }).waitFor();
    assert.equal(await status.getByText('Junior Data Analyst', { exact: true }).count(), 1);
    assert.equal(await status.getByText('Undecided career track').count(), 1);
    for (const group of ['Skills', 'Factions', 'Wellbeing', 'Relationships']) {
      assert.equal(await status.getByRole('heading', { name: group }).count(), 1);
    }
    assert.equal(await status.locator('.romance-stage').count(), 0);
    await checkText(status.locator('dt').filter({ hasText: 'Analytics' }), mobile);
    await status.getByRole('button', { name: 'Close' }).click();

    const sceneryBox = await bounds('#scenery');
    const dialogueBox = await bounds('#dialogue');
    const lineLengths = new Set();
    for (let step = 0; step < 6; step++) {
      if (step > 0) await next();
      lineLengths.add((await line.textContent()).length);
      assert.deepEqual(await bounds('#scenery'), sceneryBox, 'Scenery moved or resized on line ' + (step + 1));
      assert.deepEqual(await bounds('#background img.shown'), sceneryBox, 'Background moved or resized on line ' + (step + 1));
      assert.deepEqual(await bounds('#dialogue'), dialogueBox, 'Dialogue moved or resized on line ' + (step + 1));
      if (step === 1 && mobile) {
        const scrollTop = await line.evaluate((text) => {
          text.textContent = text.textContent.repeat(12);
          const scroll = document.getElementById('dialogue-scroll');
          scroll.scrollTop = scroll.scrollHeight;
          return scroll.scrollTop;
        });
        assert(scrollTop > 0, 'Long dialogue must scroll inside its panel');
        assert.deepEqual(await bounds('#dialogue'), dialogueBox);
      }
    }
    assert(lineLengths.size >= 5, 'Expected at least five distinct dialogue lengths');
    await advanceUntil(choice(/Rebuild the cohort/));

    assert.equal(await choice(/Rebuild the cohort/).isDisabled(), true);
    await checkText(choice(/Rebuild the cohort/).locator('small'), mobile);
    assert.match(await choice(/Rebuild the cohort/).innerText(), /Analytics 4/);
    assert.match(await choice(/Ask the producer/).innerText(), /Chance 40%/);
    assert.match(await choice(/Check the raw event/).innerText(), /Energy −10/);
    const reportLine = await line.textContent();

    await sceneAction('Saves');
    await button('Save to slot 1').click();
    await button('Close').click();
    await page.reload();
    await button('Continue').click();
    assert.equal(await line.textContent(), reportLine);
    assert.equal(await choice(/Rebuild the cohort/).isDisabled(), true);

    if (useCheck) {
      await choice(/Ask the producer/).click();
      await page.getByRole('status').filter({ hasText: /Check (passed|failed) · 40% chance/ }).waitFor();
      await page.locator('#roll').waitFor({ state: 'hidden' });
    } else {
      await choice(/Check the raw event/).click();
      assert.match(await page.locator('#toasts').innerText(), /−10 Energy/);
    }
    const afterChoice = await line.textContent();
    await next();
    const nextLine = await line.textContent();
    assert.notEqual(nextLine, afterChoice);
    await page.reload();
    await button('Continue').click();
    assert.equal(await line.textContent(), nextLine);

    await advanceUntil(choice(/Join Ollie for karaoke/));
    assert.equal(await page.locator('#choices.evening .activity-icon').count(), 3);
    await checkText(choice(/Join Ollie for karaoke/), mobile);
    await choice(/Join Ollie for karaoke/).click();
    await advanceUntil(choice(/Ask Ollie out/));
    await sceneAction('Settings');
    const settings = page.locator('#settings');
    await checkText(settings.getByText('Enable optional romance'), mobile);
    await page.getByLabel('Text speed').selectOption('instant');
    await page.getByLabel('Font size').selectOption('large');
    const romance = page.getByRole('checkbox', { name: 'Enable optional romance' });
    await romance.uncheck();
    await button('Close').click();
    assert.equal(await choice(/Ask Ollie out/).count(), 0);
    assert.equal(await page.locator('html').evaluate((html) => html.dataset.fontSize), 'large');
    if (useCheck) {
      await sceneAction('Settings');
      await romance.check();
      const auto = page.getByRole('checkbox', { name: 'Auto-advance dialogue' });
      await auto.check();
      await button('Close').click();
      await page.emulateMedia({ reducedMotion: 'no-preference' });
      await choice(/Ask Ollie out/).click();
      assert.match(await line.textContent(), /At the door/);
      await line.filter({ hasText: /How about Saturday/ }).waitFor({ timeout: 12000 });
      await sceneAction('Settings');
      await auto.uncheck();
      await button('Close').click();
      await page.emulateMedia({ reducedMotion: 'reduce' });
      await button('Open status sheet').click();
      assert.equal(await status.locator('.romance-stage').textContent(), 'Spark');
      await status.getByRole('button', { name: 'Close' }).click();
      await sceneAction('Settings');
      await romance.uncheck();
      await button('Close').click();
      await button('Open status sheet').click();
      assert.equal(await status.locator('.romance-stage').count(), 0);
      assert.match(await status.locator('.system-row').filter({ hasText: 'Ollie' }).textContent(), /\+1/);
      await status.getByRole('button', { name: 'Close' }).click();
    } else {
      await choice(/Thank Ollie/).click();
    }
    await checkWidth();
    const report = page.locator('#chapter-report');
    const finish = page.locator('#finish');
    const lines = [];
    let levLines = 0;
    while (!(await report.isVisible()) && lines.length < 20) {
      lines.push(await line.textContent());
      if (await page.locator('#lev-review-header').isVisible()) {
        levLines++;
        await checkText(line, mobile);
      }
      await next();
    }
    assert.equal(levLines, 2);
    await report.getByRole('heading', { name: 'Quarterly report' }).waitFor();
    await checkText(report.locator('#report-title'), mobile);
    if (!useCheck) {
      assert.match(await report.getByRole('heading', { name: 'Skills' }).locator('..').innerText(), /Analytics\s*\+1/);
      assert.equal(await report.getByText('Took responsibility for the bug').count(), 1);
    }
    assert.match(await report.getByRole('heading', { name: 'Relationships' }).locator('..').innerText(), /Ollie\s*\+1/);
    await page.reload();
    await button('Continue').click();
    await report.getByRole('heading', { name: 'Quarterly report' }).waitFor();
    await report.getByRole('button', { name: 'Continue' }).click();
    await report.waitFor({ state: 'hidden' });
    assert(lines.some((text) => text.includes('she was at karaoke')));
    assert(lines.some((text) => text.includes('say it plainly')));
    assert.equal(await line.textContent(), 'The first shift is in the books.');
    await finish.click();
    await button('Continue').click();
    await sceneAction('Back to title');
    await button('Saves').click();
    await button('Load slot 1').click();
    assert.equal(await line.textContent(), reportLine);
    await checkWidth();
    await page.evaluate(() => {
      for (const hidden of [true, false]) {
        Object.defineProperty(document, 'hidden', { configurable: true, value: hidden });
        document.dispatchEvent(new Event('visibilitychange'));
      }
      delete document.hidden;
    });
    await sceneAction('Settings');
    assert.equal(await page.getByLabel('Font size').inputValue(), 'large');
    assert.equal(await page.getByLabel('Text speed').inputValue(), 'instant');
    const [download] = await Promise.all([page.waitForEvent('download'), button('Export play log').click()]);
    assert.equal(download.suggestedFilename(), 'kettlefish-play-log.json');
    const { version, events } = JSON.parse(await readFile(await download.path(), 'utf8'));
    assert.equal(version, 1);
    for (const type of ['start', 'choice', 'chapter_end', 'quit', 'return', 'event']) {
      assert(events.some((event) => event.type === type), 'Missing event: ' + type);
    }
    assert.equal(events.filter((event) => event.type === 'chapter_end').length, 1);
    assert.equal(events.find((event) => event.type === 'chapter_end').chapter, 0);
    assert(events.some((event) => event.type === 'event' && event.name === 'karaoke_followup'));
    assert(events.filter((event) => event.type === 'choice').every((event) =>
      event.episode === '0.1' && Number.isInteger(event.index) && /^[a-f0-9]+$/.test(event.textHash) && !event.text));
    if (useCheck) assert.deepEqual(events.filter((event) => event.type === 'check').map((event) => [event.skill, event.chance, typeof event.result]),
      [['communication', 40, 'boolean']]);

    await button('Reset save').click();
    const confirm = page.locator('#reset-confirm');
    await confirm.getByRole('button', { name: 'Cancel' }).click();
    await confirm.waitFor({ state: 'hidden' });
    assert.equal(await settings.isVisible(), true);
    await button('Reset save').click();
    await confirm.getByRole('button', { name: 'Delete saves' }).click();
    assert.equal(await button('Continue').isDisabled(), true);
    await button('Saves').click();
    assert.equal(await button('Load slot 1').isDisabled(), true);
    assert.deepEqual(errors, []);
    console.log(browserType.name() + ' ' + width + '×' + height + ': demo, saves, layout and network passed.');
  } finally {
    await browser.close();
  }
}

async function testTelegram() {
  const browser = await chromium.launch();
  try {
    for (const signal of ['hash', 'proxy']) {
      const page = await browser.newPage({ viewport: { width: 390, height: 844 } });
      if (signal === 'proxy') await page.addInitScript(() => { window.TelegramWebviewProxy = {}; });
      let requests = 0;
      await page.route('https://telegram.org/js/telegram-web-app.js', (route) => {
        requests++;
        return route.fulfill({ contentType: 'application/javascript', body: `
          const state = window.testTelegram = { ready: 0, expanded: 0, backVisible: false };
          const style = document.documentElement.style;
          style.setProperty('--tg-safe-area-inset-top', '24px');
          style.setProperty('--tg-content-safe-area-inset-top', '12px');
          window.Telegram = { WebApp: {
            ready: () => state.ready++,
            expand: () => state.expanded++,
            themeParams: { bg_color: '#314159' },
            BackButton: {
              show: () => state.backVisible = true,
              hide: () => state.backVisible = false,
              onClick: (callback) => state.back = callback,
            },
          }};
        ` });
      });
      await page.goto(url + (signal === 'hash' ? '#tgWebAppData=mock' : ''));
      await page.waitForFunction(() => window.testTelegram?.ready === 1);
      assert.equal(requests, 1);
      assert.equal(await page.evaluate(() => window.testTelegram.expanded), 1);
      assert.equal(await page.locator('main').evaluate((main) => getComputedStyle(main).paddingTop), '36px');
      assert.equal(await page.locator('html').evaluate((html) => getComputedStyle(html).backgroundColor), 'rgb(49, 65, 89)');
      assert.equal(await page.evaluate(() => window.testTelegram.backVisible), false);

      await page.getByRole('button', { name: 'Settings', exact: true }).click();
      await page.waitForFunction(() => window.testTelegram.backVisible);
      await page.getByRole('button', { name: 'Reset save', exact: true }).click();
      await page.evaluate(() => window.testTelegram.back());
      await page.locator('#reset-confirm').waitFor({ state: 'hidden' });
      assert.equal(await page.locator('#settings').isVisible(), true);
      await page.evaluate(() => window.testTelegram.back());
      await page.waitForFunction(() => !window.testTelegram.backVisible);
      await page.getByRole('button', { name: 'New game' }).click();
      await page.waitForFunction(() => window.testTelegram.backVisible);
      await page.evaluate(() => window.testTelegram.back());
      await page.locator('#title').waitFor();
      await page.waitForFunction(() => !window.testTelegram.backVisible);

      await page.getByRole('button', { name: 'New game' }).click();
      await page.getByRole('textbox', { name: 'What should the team call you?' }).fill('Alex');
      await page.getByRole('button', { name: 'Begin' }).click();
      await page.locator('#card-advance').click();
      await page.getByRole('button', { name: 'Menu', exact: true }).click();
      await page.locator('#scene-menu').waitFor();
      await page.waitForFunction(() => window.testTelegram.backVisible);
      await page.evaluate(() => window.testTelegram.back());
      await page.locator('#scene-menu').waitFor({ state: 'hidden' });
      await page.waitForFunction(() => !window.testTelegram.backVisible);
      assert.equal(await page.locator('#scene').isVisible(), true);
      await page.close();
    }
  } finally {
    await browser.close();
  }
  console.log('Telegram: hash and proxy launch, SDK, safe areas, theme and nested BackButton passed.');
}

try {
  await run(chromium, { isMobile: true, hasTouch: true }, 390, 844, false);
  await run(chromium, {}, 1300, 800, true);
  await run(webkit, devices['iPhone 13'], 390, 844, false);
  await testTelegram();
} finally {
  await new Promise((resolve, reject) => server.httpServer.close((error) => error ? reject(error) : resolve()));
}
