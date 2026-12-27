import { english, type Translate } from '../i18n/index.ts';
import { meterLabel, roleLabel } from '../i18n/labels.ts';
import { meterById } from '../config/meters.ts';

export const positions = ['left', 'center', 'right'] as const;
export type Position = typeof positions[number];
export type Portrait = { character: string; emotion: string; pose?: string; outfit?: string };
export type Scene = { background: string | null; portraits: Partial<Record<Position, Portrait>> };

const assetId = /^[a-z][a-z0-9_]*$/;

export function isAssetId(value: unknown): value is string {
  return typeof value === 'string' && assetId.test(value);
}

export function backgroundPath(id: string) {
  return 'assets/backgrounds/bg_' + id + '.webp';
}

export function portraitPath(character: string, emotion: string) {
  return 'assets/characters/' + character + '_' + emotion + '.webp';
}

/** Variant art lives in assets/characters/variants/<char>/<outfit|default>/<pose|default>/<emotion>.webp (SPEC 6.3). */
export function variantPath(character: string, outfit: string | undefined, pose: string | undefined, emotion: string) {
  return 'assets/characters/variants/' + character + '/' + (outfit ?? 'default') + '/' + (pose ?? 'default') + '/' + emotion + '.webp';
}

/** Most specific art that exists: outfit+pose, then outfit, then pose, then the base portrait. */
export function resolvePortrait(portrait: Portrait, available: ReadonlySet<string>) {
  const { character, emotion, pose, outfit } = portrait;
  const candidates = [
    outfit && pose ? variantPath(character, outfit, pose, emotion) : '',
    outfit ? variantPath(character, outfit, undefined, emotion) : '',
    pose ? variantPath(character, undefined, pose, emotion) : '',
  ].filter(Boolean);
  return candidates.find((path) => available.has(path)) ?? portraitPath(character, emotion);
}

export type LineTag =
  | { kind: 'bg' | 'hide' | 'speaker' | 'title' | 'toast' | 'event' | 'chapter_end'; value: string }
  | { kind: 'show'; position: Position; character: string; emotion: string; pose?: string; outfit?: string }
  | { kind: 'lev' | 'evening' };

function splitTag(tag: string) {
  const match = /^([a-z_]+)(?:\s*:\s*(.*))?$/.exec(tag.trim());
  if (!match || match[2] === '') throw new Error('Malformed tag: ' + tag);
  return { name: match[1], value: match[2] };
}

export function parseLineTags(tags: readonly string[] = []): LineTag[] {
  return tags.map((tag) => {
    const { name, value } = splitTag(tag);
    if (value === undefined && (name === 'lev' || name === 'evening')) return { kind: name };
    if (value) {
      switch (name) {
        case 'bg':
        case 'hide':
        case 'event':
          if (isAssetId(value)) return { kind: name, value };
          break;
        case 'speaker':
        case 'title':
        case 'toast':
          return { kind: name, value };
        case 'chapter_end':
          if (/^\d+$/.test(value)) return { kind: name, value };
          break;
        case 'show': {
          const [character, emotion, position, ...options] = value.split(/\s+/);
          const variant: { pose?: string; outfit?: string } = {};
          const valid = options.every((option) => {
            const match = /^(pose|outfit)=(.+)$/.exec(option);
            if (!match || !isAssetId(match[2]) || variant[match[1] as 'pose' | 'outfit']) return false;
            variant[match[1] as 'pose' | 'outfit'] = match[2];
            return true;
          });
          if (valid && isAssetId(character) && isAssetId(emotion) && positions.includes(position as Position)) {
            return { kind: name, position: position as Position, character, emotion, ...variant };
          }
          break;
        }
      }
    }
    throw new Error('Unknown or invalid line tag: ' + tag);
  });
}

export function taggedAssets(tags: LineTag[]) {
  return tags.flatMap((tag) => {
    if (tag.kind === 'bg') return [backgroundPath(tag.value)];
    if (tag.kind === 'show') return [portraitPath(tag.character, tag.emotion)];
    return [];
  });
}

export function updateScene(scene: Scene, tags: LineTag[]): Scene {
  const next = { background: scene.background, portraits: { ...scene.portraits } };
  // A new background is a new place: nobody carries over unless the line shows them again.
  for (const tag of tags) {
    if (tag.kind === 'bg' && tag.value !== next.background) next.portraits = {};
    if (tag.kind === 'bg') next.background = tag.value;
  }
  for (const tag of tags) {
    if (tag.kind === 'hide' && tag.value === 'all') next.portraits = {};
    if (tag.kind === 'hide' || tag.kind === 'show') {
      const character = tag.kind === 'show' ? tag.character : tag.value;
      for (const position of positions) {
        if (next.portraits[position]?.character === character) delete next.portraits[position];
      }
    }
    if (tag.kind === 'show') {
      const { character, emotion, pose, outfit } = tag;
      next.portraits[tag.position] = { character, emotion, ...(pose && { pose }), ...(outfit && { outfit }) };
    }
  }
  return next;
}

type Scalar = string | boolean | number;
type Operator = '>=' | '<=' | '>' | '<' | '==' | '!=' | '=';
export type Requirement = { id: string; operator: Operator; value: Scalar };
type Amount = { id: string; amount: number };
export type ChoiceTags = { requirements: Requirement[]; check?: Amount; cost?: Amount; icon?: string; romance: boolean; last: boolean };
export type ReadVariable = (id: string) => unknown;

export function parseRequirement(raw: string): Requirement {
  const match = /^([a-z][a-z0-9_]*)\s*(>=|<=|==|!=|>|<|=)\s*(-?\d+(?:\.\d+)?|true|false|"(?:[^"\\]|\\.)*")$/.exec(raw.trim());
  if (!match) throw new Error('Invalid requirement: ' + raw);
  const operator = match[2] as Operator;
  const value: Scalar = JSON.parse(match[3]);
  if ((['>', '<', '>=', '<='].includes(operator) && typeof value !== 'number')
    || (typeof value === 'number' && !Number.isFinite(value))) throw new Error('Invalid requirement: ' + raw);
  return { id: match[1], operator, value };
}

export function meetsRequirement({ id, operator, value }: Requirement, read: ReadVariable) {
  const actual = read(id);
  if (actual === null || actual === undefined) throw new Error('Unknown requirement variable: ' + id);
  if (operator === '==' || operator === '=') return actual === value;
  if (operator === '!=') return actual !== value;
  if (typeof actual !== 'number' || typeof value !== 'number') throw new Error('Requirement expects a number: ' + id);
  switch (operator) {
    case '>=': return actual >= value;
    case '<=': return actual <= value;
    case '>': return actual > value;
    case '<': return actual < value;
  }
}

export function requirementLabel({ id, operator, value }: Requirement, tr: Translate = english) {
  const sign = ({ '>=': '', '<=': '≤ ', '>': '> ', '<': '< ', '==': '= ', '=': '= ', '!=': '≠ ' })[operator];
  return tr('requirement', {
    label: meterLabel(id, tr), sign,
    value: typeof value === 'boolean' ? tr(value ? 'yes' : 'no') : typeof value === 'string' ? roleLabel(value, tr) : value,
  });
}

export function parseChoiceTags(tags: readonly string[] = []): ChoiceTags {
  const result: ChoiceTags = { requirements: [], romance: false, last: false };
  for (const tag of tags) {
    const { name, value } = splitTag(tag);
    if (name === 'romance' && value === undefined) {
      result.romance = true;
    } else if (name === 'last' && value === undefined) {
      result.last = true;
    } else if (name === 'req' && value) {
      result.requirements.push(parseRequirement(value));
    } else if ((name === 'check' || name === 'cost') && value) {
      const match = /^([a-z][a-z0-9_]*)\s+(\d+)$/.exec(value);
      const meter = match && meterById.get(match[1]);
      const amount = match ? Number(match[2]) : NaN;
      if (!match || !meter || !Number.isSafeInteger(amount) || result[name]
        || (name === 'check' && (meter.group !== 'Skills' || amount > meter.max))) {
        throw new Error('Invalid ' + name + ' tag: ' + tag);
      }
      result[name] = { id: match[1], amount };
    } else if (name === 'icon' && value && ['study', 'rest', 'social', 'romance', 'work'].includes(value)) {
      result.icon = value;
    } else {
      throw new Error('Unknown or invalid choice tag: ' + tag);
    }
  }
  return result;
}
