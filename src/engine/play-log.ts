type Episode = string | number;

export type PlayEvent =
  | { type: 'start' | 'quit' | 'return' }
  | { type: 'choice'; episode: Episode; textHash: string; index: number }
  | { type: 'check'; skill: string; chance: number; result: boolean }
  | { type: 'chapter_end'; chapter: number }
  | { type: 'event'; name: string };

type Entry = PlayEvent & { at: number };
const key = 'kettlefish.play-log';
const capacity = 500;

export class PlayLog extends EventTarget {
  private pending: Entry[] = [];

  constructor(private readonly storage: Storage) {
    super();
  }

  private read(): Entry[] {
    const value: unknown = JSON.parse(this.storage.getItem(key) ?? '[]');
    return Array.isArray(value) ? value.slice(-capacity) : [];
  }

  record(event: PlayEvent) {
    const entry = { ...event, at: Date.now() };
    this.pending = [...this.pending, entry].slice(-capacity);
    try {
      let saved: Entry[];
      try {
        saved = this.read();
      } catch {
        saved = [];
      }
      this.storage.setItem(key, JSON.stringify([...saved, ...this.pending].slice(-capacity)));
      this.pending = [];
    } catch {
      // Keep recording for the current page if storage is unavailable.
    }
    this.dispatchEvent(new CustomEvent(event.type, { detail: entry }));
  }

  exportJson() {
    let saved: Entry[];
    try {
      saved = this.read();
    } catch {
      saved = [];
    }
    return JSON.stringify({ version: 1, events: [...saved, ...this.pending].slice(-capacity) }, null, 2);
  }
}

export function downloadPlayLog(log: PlayLog) {
  const url = URL.createObjectURL(new Blob([log.exportJson()], { type: 'application/json' }));
  const link = document.createElement('a');
  link.href = url;
  link.download = 'kettlefish-play-log.json';
  link.hidden = true;
  document.body.append(link);
  link.click();
  link.remove();
  window.setTimeout(() => URL.revokeObjectURL(url), 1000);
}
