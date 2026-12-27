import { readFileSync } from 'node:fs';
import { dirname } from 'node:path';
import { Compiler, CompilerOptions } from 'inkjs/full';
import { PosixFileHandler } from 'inkjs/compiler/FileHandler/PosixFileHandler';
import { describe, expect, it } from 'vitest';
import { decisionsSince } from '../src/engine/chapter.ts';
import { Game } from '../src/engine/game.ts';
import { checkChance, clamp, meterToasts, nextRandom } from '../src/engine/rules.ts';
import { fingerprint, readSave, writeSave } from '../src/engine/saves.ts';
import {
  meetsRequirement, parseChoiceTags, parseLineTags, parseRequirement, requirementLabel, resolvePortrait, taggedAssets, updateScene,
} from '../src/engine/tags.ts';
import { playBots } from '../scripts/bots.ts';

const state = readFileSync('story/lib/state.ink', 'utf8');

function compileInline(body: string) {
  const functionStart = state.indexOf('=== function');
  const source = state.slice(0, functionStart) + body + '\n' + state.slice(functionStart);
  const compiler = new Compiler(source);
  try {
    return compiler.Compile().ToJson()!;
  } catch (error) {
    if (compiler.errors.length) throw new Error(compiler.errors.join('\n'), { cause: error });
    throw error;
  }
}

function fixture(path: string) {
  return new Compiler(readFileSync(path, 'utf8'),
    new CompilerOptions(path, [], true, null, new PosixFileHandler(dirname(path)))).Compile().ToJson()!;
}

const demo = fixture('story/demo-main.ink');

function gameAtReport(seed = 1234) {
  const game = new Game(demo, seed);
  game.start('Alex', true);
  while (game.story.canContinue && game.choices().length === 0) game.advance();
  return game;
}

describe('checks and requirements', () => {
  it('uses missing points, the ally bonus, and the 10–90 bounds', () => {
    expect(checkChance(4, 4, false)).toBe(50);
    expect(checkChance(3, 4, false)).toBe(40);
    expect(checkChance(3, 4, true)).toBe(50);
    expect(checkChance(7, 4, true)).toBe(60);
    expect(checkChance(0, 10, false)).toBe(10);
    expect(checkChance(0, 10, true)).toBe(10);
    expect(clamp(100, 10, 90)).toBe(90);
    expect(nextRandom(123).value).toBeGreaterThanOrEqual(0);
    expect(nextRandom(123).value).toBeLessThan(1);
  });

  it('parses numeric, boolean and string requirements and combines multiple tags', () => {
    const tags = parseChoiceTags(['req: analytics >= 4', 'req: energy < 50', 'req: flag == true']);
    const values: Record<string, unknown> = { analytics: 4, energy: 50, flag: true, track: 'engineering' };
    const read = (id: string) => values[id];
    expect(tags.requirements.map((req) => meetsRequirement(req, read))).toEqual([true, false, true]);
    expect(requirementLabel(tags.requirements[0])).toBe('Analytics 4');
    expect(meetsRequirement(parseRequirement('track != "management"'), read)).toBe(true);
    expect(meetsRequirement(parseRequirement('energy <= 50'), read)).toBe(true);
    expect(() => parseRequirement('analytics >>> 4')).toThrow('Invalid requirement');
    expect(() => parseRequirement('analytics >= "4"')).toThrow('Invalid requirement');
    expect(() => meetsRequirement(parseRequirement('fake >= 4'), read)).toThrow('Unknown requirement variable');
  });
});

describe('Ink integration', () => {
  it('parses and applies line tags and rejects misspelled tags', () => {
    const tags = parseLineTags([
      'bg: openspace_day', 'show: marta pleased left', 'speaker: Marta', 'show: marta neutral right',
      'lev', 'chapter_end: 0', 'evening', 'title: First shift', 'toast: Hello', 'event: hello',
    ]);
    expect(taggedAssets(tags)).toEqual([
      'assets/backgrounds/bg_openspace_day.webp',
      'assets/characters/marta_pleased.webp',
      'assets/characters/marta_neutral.webp',
    ]);
    const scene = updateScene({ background: null, portraits: {} }, tags);
    expect(scene.portraits).toEqual({ right: { character: 'marta', emotion: 'neutral' } });
    expect(updateScene(scene, parseLineTags(['hide: all'])).portraits).toEqual({});
    expect(() => parseLineTags(['speker: Marta'])).toThrow('Unknown or invalid line tag');
    expect(() => parseChoiceTags(['cost: missing 10'])).toThrow('Invalid cost tag');
  });

  it('parses pose and outfit variants and falls back to the most specific art that exists', () => {
    const tags = parseLineTags(['show: dana pleased left pose=arms_crossed outfit=evening']);
    expect(taggedAssets(tags)).toEqual(['assets/characters/dana_pleased.webp']);
    const portrait = updateScene({ background: null, portraits: {} }, tags).portraits.left!;
    expect(portrait).toEqual({ character: 'dana', emotion: 'pleased', pose: 'arms_crossed', outfit: 'evening' });
    const both = 'assets/characters/variants/dana/evening/arms_crossed/pleased.webp';
    const outfit = 'assets/characters/variants/dana/evening/default/pleased.webp';
    const pose = 'assets/characters/variants/dana/default/arms_crossed/pleased.webp';
    expect(resolvePortrait(portrait, new Set([both, outfit, pose]))).toBe(both);
    expect(resolvePortrait(portrait, new Set([outfit, pose]))).toBe(outfit);
    expect(resolvePortrait(portrait, new Set([pose]))).toBe(pose);
    expect(resolvePortrait(portrait, new Set())).toBe('assets/characters/dana_pleased.webp');
    expect(() => parseLineTags(['show: dana pleased left mood=happy'])).toThrow('Unknown or invalid line tag');
    expect(() => parseLineTags(['show: dana pleased left pose=a pose=b'])).toThrow('Unknown or invalid line tag');
  });

  it('clamps Ink helpers and reports actual meter changes', () => {
    const source = [
      '~ analytics = 2',
      '~ motivation = 25',
      '~ gain("analytics", 4)',
      '~ motivation = 75',
      '~ gain("analytics", 1)',
      '~ gain("technical", 20)',
      '~ spend_energy(100)',
      '~ end_episode()',
      '~ rest(10)',
      '~ rep("team", 100)',
      '~ rel("ollie", -20)',
      'The helpers have run.',
      '-> END',
    ].join('\n');
    const game = new Game(compileInline(source), 1);
    game.start('Alex', true);
    expect(game.read('analytics')).toBe(6);
    expect(game.read('technical')).toBe(10);
    expect(game.read('energy')).toBe(10);
    expect(game.read('burnout')).toBe(10); // energy 0 at episode end: +10 (SPEC 4.3)
    expect(game.read('team')).toBe(100);
    expect(game.read('rel_ollie')).toBe(-5);
    expect(game.frame.notices).toEqual([]); // meter changes are not announced
    expect(meterToasts({ energy: 80, rom_ollie: 0 }, { energy: 80, rom_ollie: 1 }, false)).toEqual([]);
  });

  it('shows the cost, preserves disabled choices, and uses Ink to spend energy', () => {
    const game = gameAtReport();
    const [required, check, cost] = game.choices();
    expect(required.enabled).toBe(false);
    expect(() => game.choose(required.index)).toThrow('unavailable');
    expect(check.chance).toBe(40);
    expect(cost.cost).toEqual({ id: 'energy', amount: 10 });
    game.choose(cost.index);
    expect(game.read('energy')).toBe(70);
    expect(game.frame.notices).toEqual([]);
  });

  it('adds +5 burnout below 20 energy and +10 below 10 at episode end', () => {
    const run = (energy: number) => {
      const game = new Game(compileInline([`~ energy = ${energy}`, '~ end_episode()', 'Done.', '-> END'].join('\n')), 1);
      game.start('Alex', true);
      return game.read('burnout');
    };
    expect([run(25), run(15), run(5)]).toEqual([0, 5, 10]);
  });

  it('shuffles choices per playthrough, keeps the order across saves and menus, and pins # last', () => {
    const compiled = compileInline([
      '-> menu', '=== menu ===', 'Pick.',
      '* [One.] -> menu', '* [Two.] -> menu', '* [Three.] -> menu', '* [Hub. # last] -> menu',
    ].join('\n'));
    const texts = (game: Game) => game.shuffledChoices().map((choice) => choice.text);
    const open = (seed: number) => {
      const game = new Game(compiled, 1);
      game.story.state.storySeed = seed;
      game.start('Alex', true);
      while (game.story.canContinue) game.advance();
      return game;
    };
    const first = { 'One.': 0, 'Two.': 0, 'Three.': 0, 'Hub.': 0 };
    for (let seed = 0; seed < 100; seed++) {
      const game = open(seed);
      const order = texts(game);
      first[order[0] as keyof typeof first]++;
      expect(order[3]).toBe('Hub.');
      expect(texts(Game.restore(compiled, game.save('test')))).toEqual(order);
      // Coming back to the menu keeps the relative order of what is left.
      game.choose(game.shuffledChoices()[1].index);
      while (game.story.canContinue) game.advance();
      expect(texts(game)).toEqual(order.filter((_, i) => i !== 1));
    }
    for (const option of ['One.', 'Two.', 'Three.'] as const) expect(first[option]).toBeGreaterThan(20);
  });

  it('disables a choice whose cost is above the current meter', () => {
    const game = new Game(compileInline([
      '~ energy = 15', 'Evening.',
      '* [Study. # cost: energy 20] -> END',
      '* [Rest.] -> END',
    ].join('\n')), 1);
    game.start('Alex', true);
    while (game.story.canContinue) game.advance();
    const [study, rest] = game.choices();
    expect(study).toMatchObject({ enabled: false, affordable: false });
    expect(() => game.choose(study.index)).toThrow('unavailable');
    expect(rest).toMatchObject({ enabled: true, affordable: true });
  });

  it('keeps evening presentation until a choice and clears Lev presentation on an untagged line', () => {
    const game = new Game(compileInline([
      'Go out. # evening', 'Pick an activity.',
      '* [Rest. # icon: rest] -> demo_rest',
      '=== demo_rest ===', 'Take it easy. # lev', 'See you tomorrow. # lev',
      'The café closes.', '-> END',
    ].join('\n')), 1);
    game.start('Alex', true);
    game.advance();
    expect(game.frame.evening).toBe(true);
    expect(game.choices()[0].icon).toBe('rest');
    game.choose(0);
    expect(game.frame).toMatchObject({ evening: false, lev: true });
    game.advance();
    expect(game.frame.lev).toBe(true);
    game.advance();
    expect(game.frame.lev).toBe(false);
  });

  it('keeps a baseline across saves and tracks only decisions made in the chapter', () => {
    const game = new Game(compileInline([
      '~ analytics = 4', '~ k_owned_the_bug = true', 'The prologue.',
      '~ chapter = 1', '~ gain("analytics", 1)', 'The first chapter.',
      '~ k_rated_dana = "fair"', 'Quarter closed. # chapter_end: 1',
      'Keep going.', '-> END',
    ].join('\n')), 1);
    game.start('Alex', true);
    game.advance();
    const restored = Game.restore(game.compiled, game.save('inline'));
    restored.advance();
    expect(restored.chapterStart?.meters.analytics).toBe(4);
    expect(restored.read('analytics')).toBe(5);
    expect(decisionsSince(restored.chapterStart, restored.chapterSnapshot())).toEqual([['k_rated_dana', 'fair']]);
    expect(restored.frame.chapterEnd).toBe('1');
    expect(Game.restore(game.compiled, restored.save('inline')).frame.chapterEnd).toBe('1');
    restored.dismissChapterReport();
    expect(Game.restore(game.compiled, restored.save('inline')).frame.chapterEnd).toBeUndefined();
  });

  it('uses the engine romance tag independently of Ink choice guards', () => {
    const source = '\nChoose.\n* [Flirt. # romance] -> END\n* [Say goodnight.] -> END\n';
    const game = new Game(compileInline(source), 1);
    game.start('Alex', false);
    expect(game.choices().map((choice) => choice.text)).toEqual(['Say goodnight.']);
    game.setRomance(true);
    expect(game.choices().map((choice) => choice.text)).toEqual(['Flirt.', 'Say goodnight.']);
  });

  it('round-trips the exact frame, choice tags, Ink state and next check roll', () => {
    const first = gameAtReport();
    const storyId = fingerprint(demo);
    const storyIds = { en: storyId, uk: 'uk-story' };
    const entries = new Map<string, string>();
    const storage = {
      getItem: (key: string) => entries.get(key) ?? null,
      setItem: (key: string, value: string) => entries.set(key, value),
    } as Storage;

    writeSave(storage, 'auto', first.save(storyId));
    expect(readSave(storage, 1, storyIds)).toBeNull();
    expect(readSave(storage, 'auto', { ...storyIds, en: 'unrelated-story' })).toBeNull();
    const restored = Game.restore(demo, readSave(storage, 'auto', storyIds)!);
    expect(restored.frame).toEqual(first.frame);
    expect(restored.scene).toEqual(first.scene);
    expect(restored.choices()).toEqual(first.choices());
    expect(restored.read('player_name')).toBe('Alex');
    const check = first.choices().find((option) => option.check)!;
    const roll = first.choose(check.index);
    expect(roll).toEqual(restored.choose(check.index));
    expect(restored.frame).toEqual(first.frame);
    expect(restored.read('check_result')).toBe(roll?.success);
    expect(restored.read('check_chance')).toBe(40);
    writeSave(storage, 3, restored.save(storyId));
    expect(readSave(storage, 3, storyIds)?.frame).toEqual(restored.frame);
  });
});

describe('bot playtests', () => {
  it('reaches the ending and both skill-check outcomes', () => {
    const { branches, endings } = playBots(demo, 40);
    expect(Array.from(endings.values())).toEqual([40]);
    expect(Array.from(branches.keys()).some((key) => key.endsWith('check passed'))).toBe(true);
    expect(Array.from(branches.keys()).some((key) => key.endsWith('check failed'))).toBe(true);
  });

  it('fails on a runtime dead end or missing art', () => {
    expect(() => playBots(fixture('tests/fixtures/dead-end.ink'), 1)).toThrow('Dead end');
    expect(() => playBots(fixture('tests/fixtures/missing-asset.ink'), 1)).toThrow('Missing asset');
  });

  it('fails on invalid Ink values and unknown tags', () => {
    const invalid = compileInline('~ energy = 101\nA line.\n-> END\n');
    const tagged = compileInline('A line. # unknown\n-> END\n');
    expect(() => playBots(invalid, 1)).toThrow('energy outside');
    expect(() => playBots(tagged, 1)).toThrow('Unknown or invalid line tag');
  });
});
