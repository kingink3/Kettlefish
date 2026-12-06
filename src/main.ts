import compiledStory from '../public/story.json?raw';
import { Game, type Save } from './engine/game.ts';
import { fingerprint, manualSlots, readRomance, readSave, writeRomance, writeSave, type Slot } from './engine/saves.ts';
import { loadTelegram } from './telegram.ts';
import { drawChoices, drawStage, element, initScene, preload } from './view/scene.ts';
import { template } from './view/template.ts';
import './style.css';

const storyId = fingerprint(compiledStory);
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

let game: Game | null = null;
let romance = true;
let typing: number | undefined;
let rolling: number | undefined;
let toastTimer: number | undefined;

function message(text = '') {
  const alert = element('message');
  alert.textContent = text;
  alert.hidden = !text;
}

function screen(id: 'title' | 'name' | 'scene') {
  for (const view of ['title', 'name', 'scene']) element(view).hidden = view !== id;
  if (id === 'title') element<HTMLButtonElement>('continue-game').disabled = !readSave(storage, 'auto', storyId);
}

function save(slot: Slot) {
  if (!game) return;
  try {
    writeSave(storage, slot, game.save(storyId));
  } catch {
    message('Could not save this game. Device storage may be unavailable.');
  }
}

function restore(snapshot: Save | null) {
  if (!snapshot) return;
  try {
    const restored = Game.restore(compiledStory, snapshot);
    restored.setRomance(romance);
    restored.choices();
    game = restored;
    screen('scene');
    save('auto');
    render(true);
  } catch {
    message('This save could not be loaded.');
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

function completeLine() {
  if (!game) return;
  clearInterval(typing);
  typing = undefined;
  element('dialogue-text').textContent = game.frame.text;
  const shownChoices = drawChoices(game, choose);
  element('finish').hidden = !game.ended;
  advance().disabled = game.ended || shownChoices > 0;
  element('advance-hint').hidden = advance().disabled;
  if (!game.ended && !game.story.canContinue && shownChoices === 0) {
    message('No choices are available. Open a saved game to resume.');
  }
}

function render(instant = false) {
  if (!game) return;
  clearInterval(typing);
  typing = undefined;
  drawStage(game);

  const { frame } = game;
  element('speaker').textContent = frame.speaker;
  element('speaker').hidden = !frame.speaker;
  element('dialogue-accessible').textContent = frame.speaker ? frame.speaker + ': ' + frame.text : frame.text;
  element('title-card').hidden = !frame.title;
  element('card-heading').textContent = frame.title;
  element('card-text').textContent = frame.text;
  element('scene').classList.toggle('show-title', !!frame.title);
  element('roll').hidden = true;
  showNotices(frame.notices);

  if (!instant) {
    for (const name of game.events) document.dispatchEvent(new CustomEvent('kettlefish:story-event', { detail: name }));
  }

  element('choices').hidden = true;
  element('finish').hidden = true;
  advance().disabled = false;
  element('advance-hint').hidden = false;
  if (instant || reduceMotion.matches || frame.title || !frame.text) {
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
    }, 26);
  }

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

function nextLine(fromCard = false) {
  if (!game || rolling !== undefined) return;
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
    render();
  } catch (error) {
    failStory(error);
  }
}

function choose(index: number) {
  if (!game || rolling !== undefined) return;
  try {
    const roll = game.choose(index);
    save('auto');
    if (!roll) {
      render();
      return;
    }

    for (const button of element('choices').querySelectorAll('button')) button.disabled = true;
    const overlay = element('roll');
    overlay.textContent = (roll.success ? 'Check passed' : 'Check failed') + ' · ' + roll.chance + '% chance';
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
  message('The story could not continue. Try opening a saved game.');
}

function home() {
  clearInterval(typing);
  clearTimeout(rolling);
  typing = undefined;
  rolling = undefined;
  for (const dialog of document.querySelectorAll('dialog[open]')) (dialog as HTMLDialogElement).close();
  game = null;
  message();
  screen('title');
}

function renderSlots() {
  const container = element('slots');
  container.replaceChildren(...manualSlots.map((slot) => {
    const snapshot = readSave(storage, slot, storyId);
    const row = document.createElement('div');
    row.className = 'slot';
    const summary = document.createElement('span');
    summary.textContent = 'Slot ' + slot + ' · ' + (snapshot ? new Date(snapshot.savedAt).toLocaleString() : 'Empty');
    const saveButton = document.createElement('button');
    saveButton.textContent = 'Save';
    saveButton.type = 'button';
    saveButton.disabled = !game;
    saveButton.setAttribute('aria-label', 'Save to slot ' + slot);
    saveButton.onclick = () => {
      save(slot);
      renderSlots();
      element('slots').querySelector<HTMLButtonElement>('[aria-label="Save to slot ' + slot + '"]')?.focus();
    };
    const loadButton = document.createElement('button');
    loadButton.textContent = 'Load';
    loadButton.type = 'button';
    loadButton.disabled = !snapshot;
    loadButton.setAttribute('aria-label', 'Load slot ' + slot);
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

element('app').innerHTML = template;
initScene();
try {
  romance = readRomance(storage);
} catch {
  message('Device storage is unavailable. Saves may not survive a reload.');
}
screen('title');
loadTelegram();

element('new-game').onclick = () => {
  screen('name');
  nameInput().focus();
};
element('continue-game').onclick = () => restore(readSave(storage, 'auto', storyId));
element<HTMLFormElement>('name-form').onsubmit = (event) => {
  event.preventDefault();
  const name = nameInput().value.trim();
  if (!name) {
    nameInput().setCustomValidity('Please enter a name.');
    nameInput().reportValidity();
    return;
  }
  try {
    const fresh = new Game(compiledStory, crypto.getRandomValues(new Uint32Array(1))[0]);
    fresh.start(name, romance);
    game = fresh;
    screen('scene');
    save('auto');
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
    if (button.dataset.dialog === 'saves') renderSlots();
    if (button.dataset.dialog === 'settings') element<HTMLInputElement>('romance').checked = romance;
    element<HTMLDialogElement>(button.dataset.dialog!).showModal();
  };
}
element<HTMLInputElement>('romance').onchange = (event) => {
  romance = (event.currentTarget as HTMLInputElement).checked;
  try {
    writeRomance(storage, romance);
  } catch {
    message('This setting could not be saved on this device.');
  }
  if (!game) return;
  game.setRomance(romance);
  save('auto');
  if (rolling === undefined) render(true);
};
