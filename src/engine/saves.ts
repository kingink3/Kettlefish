import { isLocale, isPlayerGender, type Locale } from '../i18n/index.ts';
import { isChapterSnapshot } from './chapter.ts';
import type { Save } from './game.ts';
import { isAssetId, positions } from './tags.ts';

export type StoryIds = Record<Locale, string>;
export type Slot = 'auto' | 1 | 2 | 3;
export const manualSlots = [1, 2, 3] as const;
const key = (slot: Slot) => 'kettlefish.save.' + slot;

export function fingerprint(text: string) {
  let hash = 2166136261;
  for (let at = 0; at < text.length; at++) hash = Math.imul(hash ^ text.charCodeAt(at), 16777619);
  return (hash >>> 0).toString(16);
}

export function readSave(store: Storage, slot: Slot, storyIds: StoryIds): Save | null {
  try {
    const value = JSON.parse(store.getItem(key(slot)) ?? 'null');
    const locale = value?.locale ?? 'en';
    if (!value || value.version !== 1 || !isLocale(locale)
      || value.storyId !== storyIds[locale] || typeof value.ink !== 'string'
      || !Number.isInteger(value.seed) || value.seed < 0 || value.seed >= 2 ** 32
      || !Number.isFinite(value.savedAt)) return null;

    const { scene, frame, frameStart, gender } = value;
    if ((gender !== undefined && !isPlayerGender(gender))
      || (frameStart !== undefined && (!frameStart || typeof frameStart.ink !== 'string'
        || typeof frameStart.evening !== 'boolean'))) return null;
    if (!scene || (scene.background !== null && !isAssetId(scene.background))
      || !scene.portraits || Object.keys(scene.portraits).some((position) => !positions.includes(position as typeof positions[number]))) {
      return null;
    }
    for (const portrait of Object.values(scene.portraits)) {
      const candidate = portrait as { character?: unknown; emotion?: unknown } | null;
      if (!candidate || !isAssetId(candidate.character) || !isAssetId(candidate.emotion)) return null;
    }
    if (!frame || typeof frame.text !== 'string' || typeof frame.speaker !== 'string'
      || typeof frame.title !== 'string' || !Array.isArray(frame.notices)
      || !frame.notices.every((notice: unknown) => typeof notice === 'string')) return null;

    if ((frame.lev !== undefined && typeof frame.lev !== 'boolean')
      || (frame.evening !== undefined && typeof frame.evening !== 'boolean')
      || (frame.chapterEnd !== undefined && (typeof frame.chapterEnd !== 'string' || !/^\d+$/.test(frame.chapterEnd)))
      || (value.chapterStart !== undefined && !isChapterSnapshot(value.chapterStart))) return null;

    return value as Save;
  } catch {
    return null;
  }
}

export function writeSave(store: Storage, slot: Slot, save: Save) {
  store.setItem(key(slot), JSON.stringify(save));
}

export function clearSaves(store: Storage) {
  for (const slot of ['auto', ...manualSlots] as const) store.removeItem(key(slot));
}
