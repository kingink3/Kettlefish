import { readdirSync, readFileSync as readText } from 'node:fs';
import { describe, expect, it } from 'vitest';
import { Game } from '../src/engine/game.ts';
import { en } from '../src/i18n/en.ts';
import { uk } from '../src/i18n/uk.ts';
import { defaultLocale, genderedText, translator } from '../src/i18n/index.ts';
import { compileStory, storyInputs } from '../scripts/story-compiler.mjs';

describe('localisation', () => {
  it('covers the same keys and placeholders in both dictionaries with short hyphens', () => {
    expect(Object.keys(uk).sort()).toEqual(Object.keys(en).sort());
    const placeholders = (value: string) => value.match(/\{[^}]+\}/g)?.sort() ?? [];
    for (const key of Object.keys(en) as (keyof typeof en)[]) {
      expect(placeholders(uk[key])).toEqual(placeholders(en[key]));
      expect(en[key] + uk[key]).not.toMatch(/[—–]/);
    }
    expect(translator('uk')('chance', { chance: 60 })).toBe('Шанс 60%');
    expect(defaultLocale('uk-UA')).toBe('uk');
    expect(defaultLocale('ru')).toBe('en');
  });

  it('replaces each gendered word and optional ending', () => {
    const line = 'Ти сам‹/а› ‹спитав/спитала›, а потім ‹пішов/пішла›.';
    expect(genderedText(line, 'masculine')).toBe('Ти сам спитав, а потім пішов.');
    expect(genderedText(line, 'feminine')).toBe('Ти сама спитала, а потім пішла.');
    expect(genderedText('‹І/› це все.', 'feminine')).toBe(' це все.');
  });

  it('switches a live Ink save at exactly the same line index and choice set', () => {
    const enStory = compileStory(storyInputs.en);
    const ukStory = compileStory(storyInputs.uk);
    const game = new Game(enStory, 42, 'en', 'feminine');
    game.start('Alex', true);
    for (let step = 0; step < 5; step++) game.advance();
    const snapshot = game.save('en-id');
    const translated = Game.restore(ukStory, snapshot, 'uk');
    expect(translated.story.state.currentPathString).toBe(game.story.state.currentPathString);
    expect(translated.frame.text).toContain('Марта Коваль');
    expect(translated.read('player_name')).toBe('Alex');
    expect(translated.scene).toEqual(game.scene);
    expect(translated.save('uk-id')).toMatchObject({ locale: 'uk', gender: 'feminine', seed: 42 });

    while (game.story.canContinue) game.advance();
    const atChoice = Game.restore(ukStory, game.save('en-id'), 'uk');
    expect(atChoice.choices().map((option) => option.path)).toEqual(game.choices().map((option) => option.path));
    expect(atChoice.choices()[0]?.text).toContain('Спитати Тео');
    atChoice.choose(atChoice.choices()[0].index);
    game.choose(game.choices()[0].index);
    expect(atChoice.story.state.currentPathString).toBe(game.story.state.currentPathString);
    expect(atChoice.read('k_clarified_brief')).toBe(true);
  });
});


describe('Ukrainian gender markers', () => {
  it('spells out both forms where a suffix marker would build a wrong word', () => {
    for (const file of readdirSync('story/uk').filter((name) => name.endsWith('.ink'))) {
      const text = readText('story/uk/' + file, 'utf8');
      // "знав‹/ла›" renders "знавла" and "схожий‹/а›" renders "схожийа": write ‹знав/знала›, ‹схожий/схожа›.
      expect(text.match(/[а-яіїєґ'’]+(в‹\/ла›|ий‹\/а›)/g) ?? [], file).toEqual([]);
    }
  });
});
