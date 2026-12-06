import assert from 'node:assert/strict';
import { chromium, devices, webkit } from 'playwright';
import { preview } from 'vite';

const server = await preview({ base: '/Kettlefish/', preview: { host: '127.0.0.1', port: 0 } });
const { port } = server.httpServer.address();
const origin = 'http://127.0.0.1:' + port;
const url = origin + '/Kettlefish/';

async function run(browserType, context, width, height, useCheck) {
  const browser = await browserType.launch();
  try {
    const page = await browser.newPage({ ...context, viewport: { width, height }, reducedMotion: 'reduce' });
    page.setDefaultTimeout(6000);
    const errors = [];
    page.on('pageerror', (error) => errors.push(String(error)));
    page.on('request', (request) => {
      if (!request.url().startsWith(origin + '/')) errors.push('Unexpected network request: ' + request.url());
    });
    page.on('response', (response) => {
      if (response.status() >= 400) errors.push('HTTP ' + response.status() + ': ' + response.url());
    });

    const button = (name) => page.getByRole('button', { name, exact: typeof name === 'string' });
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
    await button('New game').click();
    await page.getByRole('textbox', { name: 'What should the team call you?' }).fill('Alex');
    assert.equal(await page.getByText(/Includes optional romance/).isVisible(), true);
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
    await checkWidth();
    await advanceUntil(choice(/Rebuild the cohort/));

    assert.equal(await choice(/Rebuild the cohort/).isDisabled(), true);
    assert.match(await choice(/Rebuild the cohort/).innerText(), /Analytics 4/);
    assert.match(await choice(/Ask the producer/).innerText(), /Chance 40%/);
    assert.match(await choice(/Check the raw event/).innerText(), /Energy −10/);
    const reportLine = await line.textContent();

    await button('Saves').click();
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
    await choice(/Join Ollie for karaoke/).click();
    assert.equal(await choice(/Ask Ollie out/).isVisible(), true);
    await button('Settings').click();
    await page.getByRole('checkbox', { name: 'Enable optional romance' }).uncheck();
    await button('Close').click();
    assert.equal(await choice(/Ask Ollie out/).count(), 0);
    await choice(/Thank Ollie/).click();
    await checkWidth();
    const finish = page.locator('#finish');
    const lines = [];
    while (!(await finish.isVisible()) && lines.length < 20) {
      lines.push(await line.textContent());
      await next();
    }
    assert(lines.some((text) => text.includes('she was at karaoke')));
    assert(lines.some((text) => text.includes('say it plainly')));
    assert.equal(await line.textContent(), 'The first shift is in the books.');
    await finish.click();
    await button('Saves').click();
    await button('Load slot 1').click();
    assert.equal(await line.textContent(), reportLine);
    await checkWidth();
    assert.deepEqual(errors, []);
    console.log(browserType.name() + ' ' + width + '×' + height + ': demo, saves, layout and network passed.');
  } finally {
    await browser.close();
  }
}

try {
  await run(chromium, { isMobile: true, hasTouch: true }, 390, 844, false);
  await run(chromium, {}, 1300, 800, true);
  await run(webkit, devices['iPhone 13'], 390, 844, false);
} finally {
  await new Promise((resolve, reject) => server.httpServer.close((error) => error ? reject(error) : resolve()));
}
