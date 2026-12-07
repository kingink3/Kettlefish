import { describe, expect, it } from 'vitest';
import { PlayLog } from '../src/engine/play-log.ts';
import { clearSaves } from '../src/engine/saves.ts';
import { readSettings, writeSettings } from '../src/settings.ts';

function memoryStorage() {
  const values = new Map<string, string>();
  return {
    getItem: (key: string) => values.get(key) ?? null,
    setItem: (key: string, value: string) => { values.set(key, value); },
    removeItem: (key: string) => { values.delete(key); },
  } as Storage;
}

describe('local settings and play log', () => {
  it('keeps the latest 500 events in order and emits them through the bus', () => {
    const storage = memoryStorage();
    const log = new PlayLog(storage);
    const choices: number[] = [];
    log.addEventListener('choice', (event) => choices.push((event as CustomEvent).detail.index));
    for (let index = 0; index < 510; index++) log.record({ type: 'choice', episode: '1.2', textHash: 'abc', index });
    const restored = JSON.parse(new PlayLog(storage).exportJson());
    expect(restored.events.map((event: { index: number }) => event.index)).toEqual(choices.slice(-500));
    expect(restored.events).toHaveLength(500);
    expect(restored.events[0].index).toBe(10);
  });

  it('exports events from this page if storage is blocked', () => {
    const log = new PlayLog({
      getItem: () => { throw new Error('Unavailable'); },
      setItem: () => { throw new Error('Unavailable'); },
    } as unknown as Storage);
    log.record({ type: 'start' });
    expect(JSON.parse(log.exportJson()).events[0].type).toBe('start');
  });

  it('ignores the retired romance preference and keeps preferences and log when clearing saves', () => {
    const storage = memoryStorage();
    storage.setItem('kettlefish.romance', 'off');
    expect(readSettings(storage)).not.toHaveProperty('romance');
    const changed = { ...readSettings(storage), fontSize: 'large' as const, autoAdvance: true };
    writeSettings(storage, changed);
    const log = new PlayLog(storage);
    log.record({ type: 'start' });
    for (const slot of ['auto', '1', '2', '3']) storage.setItem('kettlefish.save.' + slot, 'saved');
    clearSaves(storage);
    expect(['auto', '1', '2', '3'].map((slot) => storage.getItem('kettlefish.save.' + slot))).toEqual([null, null, null, null]);
    expect(readSettings(storage)).toEqual(changed);
    expect(JSON.parse(new PlayLog(storage).exportJson()).events).toHaveLength(1);
  });
});
