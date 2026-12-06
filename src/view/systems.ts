import { t } from '../i18n/index.ts';
import { decisionLabel, meterLabel, roleLabel } from '../i18n/labels.ts';
import { meters } from '../config/meters.ts';
import { decisionsSince } from '../engine/chapter.ts';
import type { Game } from '../engine/game.ts';
import { clamp } from '../engine/rules.ts';
import { portraitPath } from '../engine/tags.ts';
import { element } from './scene.ts';

const groups = ['Skills', 'Factions', 'Wellbeing', 'Relationships'] as const;
const romanceStages = [null, 'spark', 'dating', 'partners'] as const;
const trackNames: Record<string, 'trackNone' | 'trackManagement' | 'trackEngineering'> = { none: 'trackNone', management: 'trackManagement', engineering: 'trackEngineering' };

function node<K extends keyof HTMLElementTagNameMap>(tag: K, text = '', className = '') {
  const result = document.createElement(tag);
  result.textContent = text;
  if (className) result.className = className;
  return result;
}

function section(title: string) {
  const group = node('section', '', 'system-group');
  group.append(node('h3', title));
  return group;
}

function row(label: string, value: string, icon?: string) {
  const item = node('div', '', 'system-row');
  const term = node('dt');
  if (icon) {
    const glyph = node('span', icon, 'system-icon');
    glyph.setAttribute('aria-hidden', 'true');
    term.append(glyph);
  }
  term.append(label);
  item.append(term, node('dd', value));
  return item;
}

function signed(value: number) {
  return value > 0 ? '+' + value : String(value);
}

export function drawStatus(game: Game) {
  element('status-role').textContent = roleLabel(String(game.read('role') ?? ''));
  element('status-track').textContent = t(trackNames[String(game.read('track'))] ?? 'trackNone');
  const values = game.chapterSnapshot().meters;
  const showRomance = game.read('romance_enabled') === true;
  element('status-groups').replaceChildren(...groups.map((name) => {
    const group = section(t(name));
    const list = node('dl');
    for (const { id, group: meterGroup, min, max, icon } of meters) {
      if (meterGroup !== name || values[id] === undefined) continue;
      const value = clamp(values[id], min, max);
      if (name === 'Relationships') {
        const stage = showRomance ? romanceStages[values[id.replace(/^rel_/, 'rom_')]] : undefined;
        const relationship = row(meterLabel(id, t), signed(value), stage ? '♥' : '🤝');
        if (stage) relationship.querySelector('dd')?.append(node('span', t(stage), 'romance-stage'));
        list.append(relationship);
        continue;
      }
      const warning = id === 'burnout' && value >= 50;
      const item = row(meterLabel(id, t), value + ' / ' + max, icon);
      if (warning) {
        item.classList.add('warning');
        item.querySelector('dd')?.prepend(t('elevated') + ' · ');
      }
      const bar = node('meter');
      bar.min = min;
      bar.max = max;
      bar.value = value;
      bar.setAttribute('aria-hidden', 'true');
      const barRow = node('dd', '', 'system-bar');
      barRow.append(bar);
      item.append(barRow);
      list.append(item);
    }
    group.append(list);
    return group;
  }));
}

export function drawChapterReport(game: Game, chapter: string) {
  const start = game.chapterStart;
  const current = game.chapterSnapshot();
  element('report-chapter').textContent = chapter === '0' ? t('prologue') : t('chapterNumber', { chapter });
  element('report-history').hidden = !!start;
  const sections = groups.map((name) => {
    const group = section(t(name));
    const changes = node('dl');
    for (const { id, group: meterGroup } of meters) {
      if (meterGroup !== name || !start) continue;
      const delta = current.meters[id] - start.meters[id];
      if (delta) changes.append(row(meterLabel(id, t), signed(delta)));
    }
    group.append(changes.childElementCount ? changes : node('p', t(start ? 'noChange' : 'historyUnavailable')));
    return group;
  });

  const decisions = section(t('keyDecisions'));
  const list = node('dl');
  for (const [id, value] of decisionsSince(start, current)) {
    const label = decisionLabel(id);
    list.append(row(label, value === true ? t('recorded') : decisionLabel(String(value))));
  }
  decisions.append(list.childElementCount ? list : node('p', t('noDecisions')));
  element('report-groups').replaceChildren(...sections, decisions);
}

export function drawLevReview(game: Game) {
  const active = game.frame.lev;
  element('scene').classList.toggle('lev-review', active);
  element('lev-review-header').hidden = !active;
  element('dialogue').setAttribute('aria-label', t(active ? 'levReview' : 'dialogue'));
  if (active) {
    const image = element<HTMLImageElement>('lev-review-portrait');
    const lev = Object.values(game.scene.portraits).find((portrait) => portrait.character === 'lev');
    const url = import.meta.env.BASE_URL + portraitPath('lev', lev?.emotion ?? 'neutral');
    if (image.getAttribute('src') !== url) image.src = url;
  }
}
