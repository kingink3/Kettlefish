import { labelFor, meters } from '../config/meters.ts';
import { decisionsSince } from '../engine/chapter.ts';
import type { Game } from '../engine/game.ts';
import { clamp } from '../engine/rules.ts';
import { portraitPath } from '../engine/tags.ts';
import { element } from './scene.ts';

const groups = ['Skills', 'Factions', 'Wellbeing', 'Relationships'] as const;
const romanceStages = ['', 'Spark', 'Dating', 'Partners'];
const trackNames: Record<string, string> = { none: 'Undecided', management: 'Management', engineering: 'Engineering' };
const decisionLabels: Record<string, string> = {
  k_clarified_brief: 'Clarified the brief',
  k_estimates_honest: 'Gave honest estimates',
  k_owned_the_bug: 'Took responsibility for the bug',
  k_told_helen_truth: 'Gave Helen the full picture',
  k_teo_numbers: 'Teo’s numbers',
  k_weekend_for_ollie: 'Made time for Ollie over the weekend',
  k_rated_dana: 'Dana’s performance review',
  k_dana_promotion_fair: 'Handled Dana’s promotion fairly',
};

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
  element('status-role').textContent = String(game.read('role') ?? '');
  element('status-track').textContent = (trackNames[String(game.read('track'))] ?? 'Undecided') + ' career track';
  const values = game.chapterSnapshot().meters;
  const showRomance = game.read('romance_enabled') === true;
  element('status-groups').replaceChildren(...groups.map((name) => {
    const group = section(name);
    const list = node('dl');
    for (const { id, label, group: meterGroup, min, max, icon } of meters) {
      if (meterGroup !== name || values[id] === undefined) continue;
      const value = clamp(values[id], min, max);
      if (name === 'Relationships') {
        const stage = showRomance ? romanceStages[values[id.replace(/^rel_/, 'rom_')]] : undefined;
        const relationship = row(label, signed(value), stage ? '♥' : '🤝');
        if (stage) relationship.querySelector('dd')?.append(node('span', stage, 'romance-stage'));
        list.append(relationship);
        continue;
      }
      const warning = id === 'burnout' && value >= 50;
      const item = row(label, value + ' / ' + max, icon);
      if (warning) {
        item.classList.add('warning');
        item.querySelector('dd')?.prepend('Elevated · ');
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
  element('report-chapter').textContent = chapter === '0' ? 'Prologue' : 'Chapter ' + chapter;
  element('report-history').hidden = !!start;
  const sections = groups.map((name) => {
    const group = section(name);
    const changes = node('dl');
    for (const { id, label, group: meterGroup } of meters) {
      if (meterGroup !== name || !start) continue;
      const delta = current.meters[id] - start.meters[id];
      if (delta) changes.append(row(label, signed(delta)));
    }
    group.append(changes.childElementCount ? changes : node('p', start ? 'No change' : 'History unavailable'));
    return group;
  });

  const decisions = section('Key decisions');
  const list = node('dl');
  for (const [id, value] of decisionsSince(start, current)) {
    const label = decisionLabels[id] ?? labelFor(id.slice(2));
    list.append(row(label, value === true ? 'Recorded' : labelFor(String(value))));
  }
  decisions.append(list.childElementCount ? list : node('p', 'No key decisions recorded'));
  element('report-groups').replaceChildren(...sections, decisions);
}

export function drawLevReview(game: Game) {
  const active = game.frame.lev;
  element('scene').classList.toggle('lev-review', active);
  element('lev-review-header').hidden = !active;
  element('dialogue').setAttribute('aria-label', active ? 'Lev’s review' : 'Dialogue');
  if (active) {
    const image = element<HTMLImageElement>('lev-review-portrait');
    const lev = Object.values(game.scene.portraits).find((portrait) => portrait.character === 'lev');
    const url = import.meta.env.BASE_URL + portraitPath('lev', lev?.emotion ?? 'neutral');
    if (image.getAttribute('src') !== url) image.src = url;
  }
}
