import { statSync } from 'node:fs';
import { meters } from '../src/config/meters.ts';
import { Game } from '../src/engine/game.ts';
import { nextRandom } from '../src/engine/rules.ts';
import type { Locale } from '../src/i18n/index.ts';

function inspectText(text: string) {
  if (/[‹›]/.test(text)) throw new Error('Unresolved gender marker: ' + text);
}

export function playBots(compiled: string, runs = 200, locale: Locale = 'en') {
  const branches = new Map<string, number>();
  const endings = new Map<string, number>();
  const assets = new Set<string>();
  const inspectAssets = (paths: string[]) => {
    for (const path of paths) {
      if (assets.has(path)) continue;
      if (!statSync(path, { throwIfNoEntry: false })?.isFile()) throw new Error('Missing asset: ' + path);
      assets.add(path);
    }
  };

  function record(outcomes: Map<string, number>, key: string) {
    outcomes.set(key, (outcomes.get(key) ?? 0) + 1);
  }

  for (let run = 1; run <= runs; run++) {
    const game = new Game(compiled, Math.imul(run, 0x9e3779b9), locale, run % 4 < 2 ? 'feminine' : 'masculine');
    // A separate stream makes each run reproducible without coupling bot choices to skill rolls.
    let choiceSeed = Math.imul(run, 0x85ebca6b);
    let lastLine = '';
    try {
      game.start('Bot ' + run, run % 2 === 1, inspectAssets);
      for (let turn = 0; ; turn++) {
        if (turn >= 2000) throw new Error('Story exceeded 2000 steps.');
        const frame = game.displayFrame();
        for (const text of [frame.text, frame.title, ...frame.notices]) inspectText(text);
        if (frame.text) lastLine = frame.text;

        for (const { id, min, max, group } of meters) {
          const value = game.read(id);
          if (value === null && group === 'Romance') continue;
          if (typeof value !== 'number' || !Number.isFinite(value) || value < min || value > max) {
            throw new Error(id + ' outside [' + min + ', ' + max + ']: ' + String(value));
          }
        }
        if (game.ended) {
          record(endings, lastLine || '(no closing text)');
          break;
        }
        if (game.story.canContinue) {
          game.advance(inspectAssets);
          continue;
        }
        const shown = game.choices();
        for (const choice of shown) inspectText(choice.text);
        const choices = shown.filter((choice) => choice.enabled);
        if (!choices.length) throw new Error('Dead end: no selectable choices.');
        const random = nextRandom(choiceSeed);
        choiceSeed = random.seed;
        const picked = choices[Math.floor(random.value * choices.length)];
        const roll = game.choose(picked.index, inspectAssets);
        const outcome = roll ? (roll.success ? ' · check passed' : ' · check failed') : '';
        record(branches, picked.path + ' · ' + picked.text + outcome);
      }
    } catch (error) {
      const cause = error instanceof Error ? error.message : String(error);
      throw new Error('Bot ' + run + ' after ' + JSON.stringify(lastLine) + ': ' + cause, { cause: error });
    }
  }
  return { branches, endings };
}
