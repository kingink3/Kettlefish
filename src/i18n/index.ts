import { en } from './en.ts';
import { uk } from './uk.ts';

export type Locale = 'en' | 'uk';
export type PlayerGender = 'masculine' | 'feminine';
export type Key = keyof typeof en;

type Placeholders<S extends string> =
  S extends `${string}{${infer Param}}${infer Rest}` ? Param | Placeholders<Rest> : never;
export type StaticKey = { [K in Key]: Placeholders<(typeof en)[K]> extends never ? K : never }[Key];
type Values = Record<string, string | number>;
type Args<K extends Key> = [Placeholders<(typeof en)[K]>] extends [never]
  ? [] : [params: Record<Placeholders<(typeof en)[K]>, string | number>];

export type Translate = <K extends Key>(key: K, ...args: Args<K>) => string;
const dictionaries = { en, uk };
let activeLocale: Locale = 'en';

export function translator(locale: Locale): Translate {
  return (key, ...[params]) => dictionaries[locale][key].replace(
    /\{([^}]+)\}/g, (_, id: string) => String((params as Values | undefined)?.[id] ?? ''),
  );
}

export const t: Translate = (key, ...args) => translator(activeLocale)(key, ...args);
export const english = translator('en');

export function setLocale(locale: Locale) {
  activeLocale = locale;
  document.documentElement.lang = locale;
  document.title = t('gameTitle');
}

export function defaultLocale(language: string | undefined): Locale {
  return language?.toLowerCase().startsWith('uk') ? 'uk' : 'en';
}

export function isLocale(value: unknown): value is Locale {
  return value === 'en' || value === 'uk';
}

export function isPlayerGender(value: unknown): value is PlayerGender {
  return value === 'masculine' || value === 'feminine';
}

export function genderedText(text: string, gender: PlayerGender): string {
  return text.replace(/‹([^/›]*)\/([^›]*)›/g, (_, masculine: string, feminine: string) =>
    gender === 'feminine' ? feminine : masculine);
}

