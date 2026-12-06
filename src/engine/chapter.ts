import type { ReadVariable } from './tags.ts';
import { readMeters } from './rules.ts';

type Flag = boolean | string | number;

export type ChapterSnapshot = {
  meters: Record<string, number>;
  flags: Record<string, Flag>;
};

export function snapshotChapter(read: ReadVariable, flagIds: string[]): ChapterSnapshot {
  const flags: ChapterSnapshot['flags'] = {};
  for (const id of flagIds) {
    const value = read(id);
    if (typeof value === 'boolean' || typeof value === 'string' || typeof value === 'number') flags[id] = value;
  }
  return { meters: readMeters(read), flags };
}

export function decisionsSince(start: ChapterSnapshot | null, current: ChapterSnapshot) {
  return Object.entries(current.flags).filter(([id, value]) =>
    value !== start?.flags[id] && value !== false && value !== '' && value !== 'none');
}

export function isChapterSnapshot(value: unknown): value is ChapterSnapshot {
  if (!value || typeof value !== 'object') return false;
  const candidate = value as Partial<ChapterSnapshot>;
  const isRecord = (record: unknown) => !!record && typeof record === 'object' && !Array.isArray(record);
  return isRecord(candidate.meters) && isRecord(candidate.flags)
    && Object.values(candidate.meters!).every(Number.isFinite)
    && Object.entries(candidate.flags!).every(([id, flag]) =>
      /^k_[a-z0-9_]+$/.test(id) && (typeof flag === 'boolean' || typeof flag === 'string' || Number.isFinite(flag)));
}
