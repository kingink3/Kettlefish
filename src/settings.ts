import { isLocale, isPlayerGender, type Locale, type PlayerGender } from './i18n/index.ts';

export type TextSpeed = 'slow' | 'normal' | 'fast' | 'instant';
export type FontSize = 'normal' | 'large';
export type Settings = {
  textSpeed: TextSpeed;
  autoAdvance: boolean;
  romance: boolean;
  fontSize: FontSize;
  language?: Locale;
  gender: PlayerGender;
};

export const textSpeedDelay: Record<TextSpeed, number> = { slow: 48, normal: 26, fast: 14, instant: 0 };
const key = 'kettlefish.settings';
const legacyRomanceKey = 'kettlefish.romance';

export const defaultSettings: Settings = { textSpeed: 'normal', autoAdvance: false, romance: true, fontSize: 'normal', gender: 'masculine' };

export function readSettings(store: Storage): Settings {
  const legacyRomance = store.getItem(legacyRomanceKey) !== 'off';
  let value: Partial<Settings> | null;
  try {
    value = JSON.parse(store.getItem(key) ?? 'null');
  } catch {
    value = null;
  }
  const speed = value?.textSpeed;
  return {
    textSpeed: speed && Object.hasOwn(textSpeedDelay, speed) ? speed : defaultSettings.textSpeed,
    autoAdvance: value?.autoAdvance === true,
    romance: typeof value?.romance === 'boolean' ? value.romance : legacyRomance,
    language: isLocale(value?.language) ? value.language : undefined,
    gender: isPlayerGender(value?.gender) ? value.gender : defaultSettings.gender,
    fontSize: value?.fontSize === 'large' ? 'large' : 'normal',
  };
}

export function writeSettings(store: Storage, settings: Settings) {
  store.setItem(key, JSON.stringify(settings));
}
