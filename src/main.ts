import englishStory from '../public/story.en.json?raw';
import ukrainianStory from '../public/story.uk.json?raw';
import { downloadPlayLog, PlayLog } from './engine/play-log.ts';
import { Game, type Save } from './engine/game.ts';
import { clearSaves, fingerprint, manualSlots, readSave, writeSave, type Slot, type StoryIds } from './engine/saves.ts';
import { defaultSettings, readSettings, textSpeedDelay, writeSettings, type FontSize, type Settings, type TextSpeed } from './settings.ts';
import { loadTelegram } from './telegram.ts';
import { drawChoices, drawStage, element, initScene, preload } from './view/scene.ts';
import { drawChapterReport, drawLevReview, drawStatus } from './view/systems.ts';
import { drawStaticText, template } from './view/template.ts';
import { defaultLocale, isLocale, isPlayerGender, setLocale, t, type Locale } from './i18n/index.ts';
import { characterName } from './i18n/labels.ts';
import './style.css';
import './view/systems.css';

const stories = { en: englishStory, uk: ukrainianStory };
const storyIds: StoryIds = { en: fingerprint(englishStory), uk: fingerprint(ukrainianStory) };
const advance = () => element<HTMLButtonElement>('dialogue-advance');
const nameInput = () => element<HTMLInputElement>('player-name');
const reduceMotion = matchMedia('(prefers-reduced-motion: reduce)');
const storage: Storage = {
  get length() { return localStorage.length; },
  key: (index) => localStorage.key(index),
  getItem: (key) => localStorage.getItem(key),
  setItem: (key, value) => localStorage.setItem(key, value),
  removeItem: (key) => localStorage.removeItem(key),
  clear: () => localStorage.clear(),
};

const log = new PlayLog(storage);
let game: Game | null = null;
let hiddenGame: Game | null = null;
let syncTelegramBack = () => {};
let settings = defaultSettings;
let locale = defaultLocale(window.Telegram?.WebApp?.initDataUnsafe?.user?.language_code ?? navigator.language);
let autoTimer: number | undefined;
let reportGame: Game | null = null;
let typing: number | undefined;
let rolling: number | undefined;
// A new background gets a moment on its own before the cast and the text appear.
let establishing: number | undefined;
let startPending: (() => void) | undefined;
let shownBackground: string | null | undefined;
const establishingMs = 1000;
let toastTimer: number | undefined;

function message(text = '') {
  const alert = element('message');
  alert.textContent = text;
  alert.hidden = !text;
}

function screen(id: 'title' | 'name' | 'scene') {
  for (const view of ['title', 'name', 'scene']) element(view).hidden = view !== id;
  if (id === 'title') element<HTMLButtonElement>('continue-game').disabled = !readSave(storage, 'auto', storyIds);
  syncTelegramBack();
}

function save(slot: Slot) {
  if (!game) return;
  try {
    writeSave(storage, slot, game.save(storyIds[game.locale]));
  } catch {
    message(t('saveError'));
  }
}

function restore(snapshot: Save | null) {
  if (!snapshot) return;
  const savedLocale = snapshot.locale ?? 'en';
  const preferred = settings.language ?? savedLocale;
  try {
    let restored: Game;
    let usedSavedLocale = false;
    try {
      restored = Game.restore(stories[preferred], snapshot, preferred);
      restored.choices();
    } catch (error) {
      if (preferred === savedLocale) throw error;
      restored = Game.restore(stories[savedLocale], snapshot, savedLocale);
      restored.choices();
      usedSavedLocale = true;
    }
    restored.setRomance(true);
    game = restored;
    drawLocale(restored.locale);
    log.record({ type: 'return' });
    screen('scene');
    message(usedSavedLocale ? t('switchError') : '');
    save('auto');
    render(true);
  } catch {
    message(t('loadError'));
  }
}

function showNotices(notices: string[]) {
  clearTimeout(toastTimer);
  const container = element('toasts');
  container.replaceChildren(...notices.map((notice) => {
    const toast = document.createElement('div');
    toast.textContent = notice;
    return toast;
  }));
  if (notices.length) toastTimer = window.setTimeout(() => container.replaceChildren(), 3400);
}

function scheduleAutoAdvance() {
  clearTimeout(autoTimer);
  if (!settings.autoAdvance || !game?.story.canContinue || game.frame.title || game.frame.chapterEnd !== undefined
    || typing !== undefined || rolling !== undefined || advance().disabled || document.hidden
    || document.querySelector('dialog[open]')) return;

  const delay = Math.max(1600, game.frame.text.trim().split(/\s+/).length * 300);
  autoTimer = window.setTimeout(() => nextLine(), delay);
}

function showChapterReport() {
  const chapter = game?.frame.chapterEnd;
  if (!game || chapter === undefined || document.querySelector('dialog[open]')) return;
  const report = element<HTMLDialogElement>('chapter-report');
  drawChapterReport(game, chapter);
  reportGame = game;
  report.scrollTop = 0;
  report.showModal();
  syncTelegramBack();
  clearTimeout(autoTimer);
}

function completeLine() {
  if (!game) return;
  clearInterval(typing);
  typing = undefined;
  element('dialogue-text').textContent = game.displayFrame().text;
  const shownChoices = drawChoices(game, choose);
  element('finish').hidden = !game.ended;
  advance().disabled = game.ended || shownChoices > 0;
  element('advance-hint').hidden = advance().disabled;
  if (!game.ended && !game.story.canContinue && shownChoices === 0) {
    message(t('noChoices'));
  }
  scheduleAutoAdvance();
}

function render(instant = false) {
  if (!game) return;
  clearInterval(typing);
  clearTimeout(autoTimer);
  typing = undefined;
  drawStage(game);
  drawLevReview(game);

  const frame = game.displayFrame();
  const speaker = characterName(frame.speaker);
  element('speaker').textContent = speaker;
  element('speaker').hidden = !frame.speaker;
  element('dialogue-accessible').textContent = speaker ? speaker + ': ' + frame.text : frame.text;
  element('title-card').hidden = !frame.title;
  element('card-heading').textContent = frame.title;
  element('card-text').textContent = frame.text;
  element('scene').classList.toggle('show-title', !!frame.title);
  element('roll').hidden = true;
  showNotices(frame.notices);

  element('dialogue-scroll').scrollTop = 0;
  element('choices').parentElement!.scrollTop = 0;
  element('choices').hidden = true;
  element('finish').hidden = true;
  advance().disabled = false;
  element('advance-hint').hidden = false;
  const delay = textSpeedDelay[settings.textSpeed];
  const startLine = () => {
    if (instant || !delay || reduceMotion.matches || frame.title || frame.chapterEnd !== undefined || !frame.text) {
      completeLine();
    } else {
      const text = Array.from(frame.text);
      const line = element('dialogue-text');
      let end = 0;
      line.textContent = '';
      typing = window.setInterval(() => {
        end += 2;
        line.textContent = text.slice(0, end).join('');
        if (end >= text.length) completeLine();
      }, delay);
    }
  };

  clearTimeout(establishing);
  establishing = undefined;
  const background = game.scene.background;
  const newPlace = !instant && shownBackground !== undefined && background !== shownBackground
    && !frame.title && frame.chapterEnd === undefined;
  shownBackground = background;
  if (newPlace) {
    element('scene').classList.add('establishing');
    element('dialogue-text').textContent = '';
    startPending = startLine;
    establishing = window.setTimeout(endEstablishing, establishingMs);
  } else {
    element('scene').classList.remove('establishing');
    startPending = undefined;
    startLine();
  }

  showChapterReport();

  // A separate Ink instance looks ahead without advancing the player or their RNG.
  const current = game;
  requestAnimationFrame(() => {
    if (current !== game) return;
    try {
      preload(current.previewAssets());
    } catch (error) {
      console.error('Could not preload the next scene.', error);
    }
  });
}

function endEstablishing() {
  clearTimeout(establishing);
  establishing = undefined;
  element('scene').classList.remove('establishing');
  const start = startPending;
  startPending = undefined;
  start?.();
}

function recordFrame(current: Game) {
  for (const name of current.events) {
    log.record({ type: 'event', name });
    document.dispatchEvent(new CustomEvent('kettlefish:story-event', { detail: name }));
  }
  if (current.frame.chapterEnd !== undefined) log.record({ type: 'chapter_end', chapter: Number(current.frame.chapterEnd) });
}

function nextLine(fromCard = false) {
  if (!game || rolling !== undefined || game.frame.chapterEnd !== undefined) return;
  if (establishing !== undefined) {
    // A tap skips the pause and shows the whole line, like a tap during typing.
    endEstablishing();
    if (typing !== undefined) completeLine();
    return;
  }
  if (typing !== undefined) {
    completeLine();
    return;
  }
  if (fromCard && game.ended) {
    home();
    return;
  }
  if (!game.story.canContinue) {
    if (fromCard) {
      element('title-card').hidden = true;
      element('scene').classList.remove('show-title');
    }
    return;
  }
  try {
    game.advance();
    save('auto');
    recordFrame(game);
    render();
  } catch (error) {
    failStory(error);
  }
}

function choose(index: number) {
  if (!game || rolling !== undefined || game.frame.chapterEnd !== undefined) return;
  clearTimeout(autoTimer);
  try {
    const option = game.choices().find((candidate) => candidate.index === index && candidate.enabled);
    if (!option) return;
    const episode = game.read('episode');
    const roll = game.choose(index);
    save('auto');
    log.record({
      type: 'choice', episode: typeof episode === 'number' ? episode : String(episode ?? ''),
      textHash: fingerprint(option.text), index,
    });
    if (roll && option.check) log.record({ type: 'check', skill: option.check.id, chance: roll.chance, result: roll.success });
    recordFrame(game);
    if (!roll) {
      render();
      return;
    }

    for (const button of element('choices').querySelectorAll('button')) button.disabled = true;
    const overlay = element('roll');
    overlay.textContent = t(roll.success ? 'checkPassed' : 'checkFailed', { chance: roll.chance });
    overlay.hidden = false;
    rolling = window.setTimeout(() => {
      rolling = undefined;
      render();
    }, 1000);
  } catch (error) {
    failStory(error);
  }
}

function failStory(error: unknown) {
  console.error(error);
  message(t('storyError'));
}

function home() {
  clearInterval(typing);
  clearTimeout(rolling);
  clearTimeout(autoTimer);
  typing = undefined;
  rolling = undefined;
  game = null;
  hiddenGame = null;
  reportGame = null;
  for (const dialog of document.querySelectorAll<HTMLDialogElement>('dialog[open]')) dialog.close();
  message();
  screen('title');
}

function renderSlots() {
  const container = element('slots');
  container.replaceChildren(...manualSlots.map((slot) => {
    const snapshot = readSave(storage, slot, storyIds);
    const row = document.createElement('div');
    row.className = 'slot';
    const summary = document.createElement('span');
    summary.textContent = t('slot', { slot, summary: snapshot ? new Date(snapshot.savedAt).toLocaleString(document.documentElement.lang) : t('empty') });
    const saveButton = document.createElement('button');
    saveButton.textContent = t('save');
    saveButton.type = 'button';
    saveButton.dataset.saveSlot = String(slot);
    saveButton.disabled = !game;
    saveButton.setAttribute('aria-label', t('saveSlot', { slot }));
    saveButton.onclick = () => {
      save(slot);
      renderSlots();
      element('slots').querySelector<HTMLButtonElement>('[data-save-slot="' + slot + '"]')?.focus();
    };
    const loadButton = document.createElement('button');
    loadButton.textContent = t('load');
    loadButton.type = 'button';
    loadButton.disabled = !snapshot;
    loadButton.setAttribute('aria-label', t('loadSlot', { slot }));
    loadButton.onclick = () => {
      element<HTMLDialogElement>('saves').close();
      clearTimeout(rolling);
      rolling = undefined;
      restore(snapshot);
    };
    row.append(summary, saveButton, loadButton);
    return row;
  }));
}

function drawSettings() {
  element<HTMLSelectElement>('language').value = locale;
  element<HTMLSelectElement>('settings-gender').value = game?.gender ?? settings.gender;
  element<HTMLInputElement>('auto-advance').checked = settings.autoAdvance;
  element<HTMLSelectElement>('text-speed').value = settings.textSpeed;
  element<HTMLSelectElement>('font-size').value = settings.fontSize;
}

function updateSettings(updates: Partial<Settings>) {
  settings = { ...settings, ...updates };
  document.documentElement.dataset.fontSize = settings.fontSize;
  try {
    writeSettings(storage, settings);
  } catch {
    message(t('settingError'));
  }
  if (game && updates.gender !== undefined) {
    game.gender = updates.gender;
    save('auto');
    if (rolling === undefined) render(true);
  }
  if (settings.textSpeed === 'instant' && typing !== undefined) completeLine();
  scheduleAutoAdvance();
}

function drawLocale(value: Locale) {
  locale = value;
  setLocale(locale);
  drawStaticText();
  element('name-gender-field').hidden = locale !== 'uk';
  nameInput().setCustomValidity('');
  drawSettings();
}

function switchLanguage(value: Locale) {
  const alert = element('settings-error');
  alert.hidden = true;
  let translated: Game | null = null;
  if (game && value !== game.locale) {
    try {
      translated = Game.restore(stories[value], game.save(storyIds[game.locale]), value);
      translated.choices();
    } catch (error) {
      console.error('Could not restore the current line in the selected language.', error);
      drawSettings();
      alert.textContent = t('switchError');
      alert.hidden = false;
      return;
    }
  }

  if (translated) {
    clearTimeout(rolling);
    rolling = undefined;
    game = translated;
  }
  drawLocale(value);
  message();
  updateSettings({ language: value });
  if (translated) {
    save('auto');
    render(true);
  }
}

element('app').innerHTML = template;
initScene();
let storageAvailable = true;
try {
  settings = readSettings(storage);
} catch {
  storageAvailable = false;
}
drawLocale(settings.language ?? locale);
if (!storageAvailable) message(t('storageError'));
document.documentElement.dataset.fontSize = settings.fontSize;
screen('title');
const sceneMenu = element<HTMLDialogElement>('scene-menu');
const menuTrigger = element<HTMLButtonElement>('menu-trigger');
sceneMenu.onclick = (event) => {
  if (event.target === sceneMenu) sceneMenu.close();
};
const openDialog = () => Array.from(document.querySelectorAll<HTMLDialogElement>('dialog[open]')).at(-1);
syncTelegramBack = loadTelegram(
  () => !!openDialog() || !element('name').hidden,
  () => {
    const dialog = openDialog();
    if (dialog) dialog.close();
    else if (!element('name').hidden) home();
  },
  (language) => {
    if (!settings.language && !game) drawLocale(defaultLocale(language));
  },
);

element('new-game').onclick = () => {
  element<HTMLSelectElement>('name-gender').value = settings.gender;
  screen('name');
  nameInput().focus();
};
element('continue-game').onclick = () => restore(readSave(storage, 'auto', storyIds));
element<HTMLFormElement>('name-form').onsubmit = (event) => {
  event.preventDefault();
  const name = nameInput().value.trim();
  if (!name) {
    nameInput().setCustomValidity(t('nameRequired'));
    nameInput().reportValidity();
    return;
  }
  try {
    const selectedGender = element<HTMLSelectElement>('name-gender').value;
    const gender = locale === 'uk' && isPlayerGender(selectedGender) ? selectedGender : settings.gender;
    const fresh = new Game(stories[locale], crypto.getRandomValues(new Uint32Array(1))[0], locale, gender);
    fresh.start(name, true);
    game = fresh;
    screen('scene');
    save('auto');
    log.record({ type: 'start' });
    recordFrame(fresh);
    render();
  } catch (error) {
    failStory(error);
  }
};
nameInput().oninput = () => nameInput().setCustomValidity('');
advance().onclick = () => nextLine();
element('card-advance').onclick = () => nextLine(true);
for (const button of document.querySelectorAll<HTMLButtonElement>('[data-home]')) button.onclick = home;
for (const button of document.querySelectorAll<HTMLButtonElement>('[data-dialog]')) {
  button.onclick = () => {
    const id = button.dataset.dialog!;
    if (sceneMenu.contains(button)) sceneMenu.close();
    if (id === 'saves') renderSlots();
    if (id === 'settings') {
      element('settings-error').hidden = true;
      drawSettings();
    }
    if (id === 'status-sheet' && game) drawStatus(game);
    const dialog = element<HTMLDialogElement>(id);
    dialog.scrollTop = 0;
    dialog.showModal();
    if (dialog === sceneMenu) menuTrigger.setAttribute('aria-expanded', 'true');
    syncTelegramBack();
    clearTimeout(autoTimer);
  };
}
element<HTMLSelectElement>('language').onchange = (event) => {
  const value = (event.currentTarget as HTMLSelectElement).value;
  if (isLocale(value)) switchLanguage(value);
};
element<HTMLSelectElement>('settings-gender').onchange = (event) => {
  const gender = (event.currentTarget as HTMLSelectElement).value;
  if (isPlayerGender(gender)) updateSettings({ gender });
};
element<HTMLInputElement>('auto-advance').onchange = () => updateSettings({ autoAdvance: element<HTMLInputElement>('auto-advance').checked });
element<HTMLSelectElement>('text-speed').onchange = () => updateSettings({ textSpeed: element<HTMLSelectElement>('text-speed').value as TextSpeed });
element<HTMLSelectElement>('font-size').onchange = () => updateSettings({ fontSize: element<HTMLSelectElement>('font-size').value as FontSize });

element('export-play-log').onclick = () => downloadPlayLog(log);
element('reset-save').onclick = () => {
  element('reset-error').hidden = true;
  element<HTMLDialogElement>('reset-confirm').showModal();
  syncTelegramBack();
};
element('confirm-reset').onclick = () => {
  try {
    clearSaves(storage);
    home();
  } catch {
    const error = element('reset-error');
    error.textContent = t('resetError');
    error.hidden = false;
  }
};

for (const dialog of document.querySelectorAll<HTMLDialogElement>('dialog')) {
  dialog.addEventListener('close', () => {
    if (dialog === sceneMenu) menuTrigger.setAttribute('aria-expanded', String(sceneMenu.open));
    if (dialog.id === 'chapter-report' && game && reportGame === game) {
      reportGame = null;
      game.dismissChapterReport();
      save('auto');
      if (!game.frame.text && !game.frame.title && game.story.canContinue) nextLine();
      else if (!advance().disabled) advance().focus();
      else (element('choices').querySelector<HTMLButtonElement>('button:enabled') ?? element('finish')).focus();
    }
    showChapterReport();
    scheduleAutoAdvance();
    syncTelegramBack();
  });
}

reduceMotion.addEventListener('change', () => {
  if (reduceMotion.matches && typing !== undefined) completeLine();
});
document.addEventListener('visibilitychange', () => {
  if (document.hidden && game && hiddenGame !== game) {
    hiddenGame = game;
    log.record({ type: 'quit' });
  } else if (!document.hidden && hiddenGame) {
    if (hiddenGame === game) log.record({ type: 'return' });
    hiddenGame = null;
  }
  scheduleAutoAdvance();
});
