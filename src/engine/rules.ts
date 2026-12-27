import { meters } from '../config/meters.ts';
import { english, type Translate } from '../i18n/index.ts';
import { meterLabel } from '../i18n/labels.ts';
import type { ReadVariable } from './tags.ts';

export function clamp(value: number, min: number, max: number) {
  return Math.min(max, Math.max(min, value));
}

export function checkChance(skill: number, target: number, ally: boolean) {
  return clamp(50 - Math.max(0, target - skill) * 10 + (ally ? 10 : 0), 10, 90);
}

export function nextRandom(seed: number) {
  const next = (Math.imul(seed, 1664525) + 1013904223) >>> 0;
  return { seed: next, value: next / 2 ** 32 };
}

export function readMeters(read: ReadVariable) {
  const values: Record<string, number> = {};
  for (const meter of meters) {
    const value = read(meter.id);
    if (typeof value === 'number') values[meter.id] = value;
  }
  return values;
}

export function meterToasts(before: Record<string, number>, after: Record<string, number>, romance: boolean, tr: Translate = english) {
  return meters.flatMap(({ id, group }) => {
    if (group === 'Romance' && !romance) return [];
    const delta = after[id] - before[id];
    return delta ? [tr('meterToast', { delta: delta > 0 ? '+' + delta : delta, label: meterLabel(id, tr) })] : [];
  });
}

/** A stable pseudo-random sort key for one option in one playthrough (FNV-1a with a final mix). */
export function orderKey(seed: number, path: string) {
  let hash = 0x811c9dc5 ^ seed;
  hash = Math.imul(hash, 0x01000193);
  for (let i = 0; i < path.length; i++) hash = Math.imul(hash ^ path.charCodeAt(i), 0x01000193);
  hash = Math.imul(hash ^ (hash >>> 16), 0x85ebca6b);
  hash = Math.imul(hash ^ (hash >>> 13), 0xc2b2ae35);
  return (hash ^ (hash >>> 16)) >>> 0;
}
