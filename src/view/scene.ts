import { t } from '../i18n/index.ts';
import { characterName, meterLabel, roleLabel } from '../i18n/labels.ts';
import { wellbeing } from '../config/meters.ts';
import { portraitConfig } from '../config/scene.ts';
import type { Game } from '../engine/game.ts';
import { clamp } from '../engine/rules.ts';
import { backgroundPath, positions, requirementLabel, resolvePortrait } from '../engine/tags.ts';
import portraitVariants from '../config/portrait-variants.json';

const availableVariants: ReadonlySet<string> = new Set(portraitVariants);

export function element<T extends HTMLElement = HTMLElement>(id: string) {
  const node = document.getElementById(id);
  if (!node) throw new Error('Missing view element: ' + id);
  return node as T;
}

function assetUrl(path: string) {
  return import.meta.env.BASE_URL + path;
}

class ImageLayer {
  private path: string | null = null;
  private active: HTMLImageElement | null = null;
  private pending: HTMLImageElement | null = null;

  constructor(private container: HTMLElement) {}

  show(path: string | null) {
    if (this.path === path) return;
    this.path = path;
    this.pending?.remove();
    this.pending = null;
    if (!path) {
      this.retireActive();
      return;
    }

    const image = new Image();
    image.alt = '';
    image.decoding = 'async';
    this.pending = image;
    image.onload = () => {
      if (this.pending !== image) return;
      this.pending = null;
      this.retireActive();
      this.active = image;
      this.container.append(image);
      requestAnimationFrame(() => image.classList.add('shown'));
    };
    image.onerror = () => {
      if (this.pending === image) {
        this.pending = null;
        this.retireActive();
      }
    };
    image.src = assetUrl(path);
  }

  private retireActive() {
    if (this.active) {
      const old = this.active;
      old.classList.remove('shown');
      setTimeout(() => old.remove(), 250);
      this.active = null;
    }
  }
}

let bootstrapBg: ImageLayer;

function buildCards() {
  return positions.map((position) => {
    const card = document.createElement('figure');
    card.className = 'portrait ' + position;
    card.dataset.mode = portraitConfig.mode;
    const images = document.createElement('div');
    images.className = 'image-layer';
    const caption = document.createElement('figcaption');
    card.append(images, caption);
    element('cast').append(card);
    return { position, card, caption, layer: new ImageLayer(images) };
  });
}

function buildBars() {
  return wellbeing.map((meter) => {
    const item = document.createElement('span');
    item.className = 'meter ' + meter.id;
    const caption = document.createElement('span');
    caption.className = 'meter-caption';
    caption.setAttribute('aria-hidden', 'true');
    const icon = document.createElement('span');
    icon.className = 'meter-icon';
    icon.textContent = meter.icon;
    const name = document.createElement('span');
    name.className = 'meter-name';
    caption.append(icon, name);
    const bar = document.createElement('meter');
    bar.min = meter.min;
    bar.max = meter.max;
    item.append(caption, bar);
    element('wellbeing').append(item);
    return { ...meter, item, bar, name };
  });
}

let cards: ReturnType<typeof buildCards>;
let bars: ReturnType<typeof buildBars>;

export function initScene() {
  bootstrapBg = new ImageLayer(element('background'));
  cards = buildCards();
  bars = buildBars();
}

const requested = new Set<string>();

export function preload(paths: string[]) {
  for (const path of paths) {
    if (requested.has(path)) continue;
    requested.add(path);
    const image = new Image();
    image.onerror = () => { requested.delete(path); };
    image.src = assetUrl(path);
  }
}

export function drawStage(game: Game) {
  bootstrapBg.show(game.scene.background ? backgroundPath(game.scene.background) : null);
  const speaker = game.frame.speaker.toLowerCase();
  element('cast').dataset.count = String(cards.filter(({ position }) => game.scene.portraits[position]).length);
  for (const { position, card, caption, layer } of cards) {
    const portrait = game.scene.portraits[position];
    if (!portrait) {
      card.classList.remove('occupied', 'speaking');
      delete card.dataset.character;
      layer.show(null);
      continue;
    }

    const { character } = portrait;
    const label = characterName(character);
    caption.textContent = label;
    card.dataset.character = character;
    card.style.setProperty('--accent', portraitConfig.accents[character] ?? '#a99579');
    card.classList.add('occupied');
    card.classList.toggle('speaking', speaker === character);
    layer.show(resolvePortrait(portrait, availableVariants));
  }

  const role = roleLabel(String(game.read('role') ?? ''));
  element('role').textContent = role;
  element('role').title = role;
  const values = bars.map(({ id, min, max, item, bar, name }) => {
    const value = clamp(Number(game.read(id)), min, max);
    const warning = id === 'burnout' && value >= 50;
    item.classList.toggle('warning', warning);
    const label = meterLabel(id, t);
    name.textContent = label;
    bar.setAttribute('aria-label', label);
    if (warning) bar.setAttribute('aria-valuetext', t('elevatedMeter', { value, max }));
    else bar.removeAttribute('aria-valuetext');
    item.title = t('meterValue', { label, value, max }) + (warning ? ' (' + t('elevated') + ')' : '');
    bar.value = value;
    return item.title;
  });
  element('status-trigger').setAttribute('aria-description', [role, ...values].join('. '));
}

const activityIcons: Record<string, string> = { study: '▤', rest: '☾', social: '♫', romance: '♥', work: '⚒' };

export function drawChoices(game: Game, choose: (index: number) => void) {
  const container = element('choices');
  container.classList.toggle('evening', game.frame.evening);
  container.setAttribute('aria-label', t(game.frame.evening ? 'evening' : 'choices'));
  const buttons = game.shuffledChoices().map((option) => {
    const button = document.createElement('button');
    button.type = 'button';
    button.disabled = !option.enabled;
    const title = document.createElement('span');
    title.textContent = option.text;
    const content = document.createElement('span');
    content.className = 'choice-content';
    content.append(title);
    if (option.icon && game.frame.evening) {
      const icon = document.createElement('span');
      icon.className = 'activity-icon';
      icon.setAttribute('aria-hidden', 'true');
      icon.textContent = activityIcons[option.icon];
      button.append(icon);
    }
    button.append(content);
    const details = [
      ...option.requirements.map((requirement) => requirementLabel(requirement, t)),
      option.chance === undefined ? '' : t('chance', { chance: option.chance }),
      // Only explain why a choice is locked; never preview what a choice costs (owner decision 2026-12-07).
      option.cost && !option.affordable
        ? t('notEnough', { label: meterLabel(option.cost.id, t), amount: option.cost.amount })
        : '',
    ].filter(Boolean);
    if (details.length) {
      const metadata = document.createElement('small');
      metadata.textContent = details.join(' · ');
      content.append(metadata);
    }
    button.onclick = () => choose(option.index);
    return button;
  });
  container.replaceChildren(...buttons);
  container.hidden = buttons.length === 0;
  return buttons.length;
}
