import { Story } from 'inkjs';
import { genderedText, type Locale, type PlayerGender } from '../i18n/index.ts';
import { snapshotChapter, type ChapterSnapshot } from './chapter.ts';
import { checkChance, nextRandom, orderKey } from './rules.ts';
import {
  meetsRequirement, parseChoiceTags, parseLineTags, taggedAssets, updateScene,
  type ChoiceTags, type Scene,
} from './tags.ts';

export type Frame = {
  text: string; speaker: string; title: string; notices: string[];
  lev: boolean; evening: boolean; chapterEnd?: string;
};
export type Option = ChoiceTags & {
  index: number; text: string; path: string; enabled: boolean; affordable: boolean; chance?: number;
};
type FrameStart = { ink: string; evening: boolean };

export type Save = {
  version: 1; storyId: string; ink: string; seed: number;
  scene: Scene; frame: Frame; savedAt: number;
  chapterStart?: ChapterSnapshot;
  locale?: Locale;
  gender?: PlayerGender;
  frameStart?: FrameStart;
};

export type Roll = { chance: number; success: boolean };

const emptyFrame = (): Frame => ({ text: '', speaker: '', title: '', notices: [], lev: false, evening: false });

export class Game {
  readonly story: Story;
  scene: Scene = { background: null, portraits: {} };
  frame = emptyFrame();
  events: string[] = [];
  chapterStart: ChapterSnapshot | null = null;
  private readonly flagIds: string[];
  private seed: number;
  private frameStart?: FrameStart;

  constructor(
    readonly compiled: string, seed: number,
    readonly locale: Locale = 'en', public gender: PlayerGender = 'masculine',
  ) {
    this.story = new Story(compiled);
    this.seed = seed >>> 0;
    this.flagIds = Object.keys(this.story.variablesState).filter((id) => /^k_[a-z0-9_]+$/.test(id));
  }

  read = (id: string) => this.story.variablesState.$(id);

  start(name: string, romance: boolean, inspectLine?: (assets: string[]) => void) {
    this.story.variablesState.$('player_name', name);
    this.setRomance(romance);
    const initial = this.chapterSnapshot();
    this.advance(inspectLine);
    // The opening card follows any Ink setup for the first chapter.
    this.chapterStart ??= this.frame.title ? this.chapterSnapshot() : initial;
  }

  chapterSnapshot() {
    return snapshotChapter(this.read, this.flagIds);
  }

  dismissChapterReport() {
    this.frame = { ...this.frame, chapterEnd: undefined };
  }

  setRomance(enabled: boolean) {
    this.story.variablesState.$('romance_enabled', enabled);
  }

  get ended() {
    return !this.story.canContinue && this.story.currentChoices.length === 0;
  }

  displayFrame(): Frame {
    const { text, title, notices, ...rest } = this.frame;
    const display = (value: string) => genderedText(value, this.gender);
    return { ...rest, text: display(text), title: display(title), notices: notices.map(display) };
  }

  choices(): Option[] {
    if (this.story.canContinue) return [];
    const romance = this.read('romance_enabled') === true;
    return this.story.currentChoices.flatMap((choice) => {
      const tags = parseChoiceTags(choice.tags ?? []);
      if (tags.romance && !romance) return [];
      let chance: number | undefined;
      if (tags.check) {
        const value = this.read(tags.check.id);
        if (typeof value !== 'number') throw new Error('Missing check skill: ' + tags.check.id);
        chance = checkChance(value, tags.check.amount, this.read('ally_in_scene') === true);
      }
      // Evaluate every requirement even when an earlier one disables the option.
      const met = tags.requirements.map((req) => meetsRequirement(req, this.read)).every(Boolean);
      // A choice with a cost is unavailable while the meter is below that cost (SPEC 5.2).
      const current = tags.cost ? this.read(tags.cost.id) : undefined;
      const affordable = !tags.cost || typeof current !== 'number' || current >= tags.cost.amount;
      const enabled = met && affordable;
      return [{ ...tags, index: choice.index, text: genderedText(choice.text, this.gender), path: choice.pathStringOnChoice, enabled, affordable, chance }];
    });
  }

  /**
   * Choices in display order. The order differs between playthroughs, so the position says nothing
   * about the answer (SPEC 5.2a). Each option has its own key, made of the Ink story seed (kept in
   * the save) and its path (the same in every language), so loading a save, switching the language
   * or returning to a menu with fewer options never reorders what the player already saw.
   */
  shuffledChoices(): Option[] {
    const seed = this.story.state.storySeed;
    return this.choices()
      .map((option) => ({ option, key: orderKey(seed, option.path) }))
      .sort((a, b) => Number(a.option.last) - Number(b.option.last) || a.key - b.key || a.option.index - b.option.index)
      .map(({ option }) => option);
  }

  choose(index: number, inspectLine?: (assets: string[]) => void): Roll | undefined {
    const option = this.choices().find((choice) => choice.index === index && choice.enabled);
    if (!option) throw new Error('That choice is unavailable.');

    let roll: Roll | undefined;
    if (option.chance !== undefined) {
      const random = nextRandom(this.seed);
      this.seed = random.seed;
      roll = { chance: option.chance, success: random.value * 100 < option.chance };
      this.story.variablesState.$('check_result', roll.success);
      this.story.variablesState.$('check_chance', roll.chance);
    }
    this.story.ChooseChoiceIndex(index);
    this.frame = { ...this.frame, evening: false };
    this.advance(inspectLine);
    return roll;
  }

  advance(inspectLine?: (assets: string[]) => void) {
    this.frameStart = { ink: this.story.state.ToJson(), evening: this.frame.evening };
    const frame = emptyFrame();
    frame.evening = this.frame.evening;
    this.events = [];
    let steps = 0;
    while (this.story.canContinue) {
      if (++steps > 500) throw new Error('Story produced too many empty lines.');
      const previousChapter = this.read('chapter');
      const beforeLine = this.chapterSnapshot();
      const text = this.story.Continue()?.trim() ?? '';
      if (this.read('chapter') !== previousChapter) this.chapterStart = beforeLine;
      const tags = parseLineTags(this.story.currentTags ?? []);
      inspectLine?.(taggedAssets(tags));
      this.scene = updateScene(this.scene, tags);
      for (const tag of tags) {
        switch (tag.kind) {
          case 'speaker': frame.speaker = tag.value; break;
          case 'title': frame.title = tag.value; break;
          case 'toast': frame.notices.push(tag.value); break;
          case 'event': this.events.push(tag.value); break;
          case 'lev': frame.lev = true; break;
          case 'evening': frame.evening = true; break;
          case 'chapter_end': frame.chapterEnd = tag.value; break;
        }
      }
      if (text || frame.title || frame.chapterEnd !== undefined) {
        frame.text = text;
        break;
      }
      frame.speaker = '';
    }
    // Meter changes are not announced: the player should not learn which choice moved which meter (owner decision 2026-12-07).
    this.frame = frame;
  }

  previewAssets() {
    if (!this.story.canContinue) return [];
    const preview = new Story(this.compiled);
    preview.state.LoadJson(this.story.state.ToJson());
    for (let line = 0; line < 12 && preview.canContinue; line++) {
      preview.Continue();
      const assets = taggedAssets(parseLineTags(preview.currentTags ?? []));
      if (assets.length) return assets;
    }
    return [];
  }

  save(storyId: string): Save {
    return {
      version: 1, storyId, ink: this.story.state.ToJson(), seed: this.seed,
      scene: this.scene, frame: this.frame, savedAt: Date.now(),
      locale: this.locale, gender: this.gender, frameStart: this.frameStart,
      ...(this.chapterStart && { chapterStart: this.chapterStart }),
    };
  }

  private position() {
    return JSON.stringify([
      this.story.state.currentPathString, this.story.state.currentTurnIndex,
      this.story.currentChoices.map((choice) => [choice.sourcePath, choice.pathStringOnChoice]),
    ]);
  }

  static restore(compiled: string, save: Save, locale: Locale = save.locale ?? 'en') {
    const game = new Game(compiled, save.seed, locale, save.gender);
    game.story.state.LoadJson(save.ink);
    game.scene = save.scene;
    game.frame = { ...emptyFrame(), ...save.frame };
    game.chapterStart = save.chapterStart ?? null;
    game.frameStart = save.frameStart;
    if (locale !== (save.locale ?? 'en')) {
      if (!save.frameStart) throw new Error('This save has no checkpoint for the displayed line.');
      const position = game.position();
      const romance = game.read('romance_enabled') === true;

      // The post-line Ink state caches the previous language's choices and
      // output. Replay just this display step to regenerate them. No player
      // choice or engine roll is repeated.
      game.story.state.LoadJson(save.frameStart.ink);
      game.frame = { ...emptyFrame(), evening: save.frameStart.evening };
      game.advance();
      if (game.position() !== position) throw new Error('The translated story resumed at a different position.');
      game.setRomance(romance);
      game.chapterStart = save.chapterStart ?? null;
      game.frame.chapterEnd = save.frame.chapterEnd;
    }
    return game;
  }
}
