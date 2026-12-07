import { characters } from '../config/meters.ts';
import { t, type Translate } from './index.ts';

const characterIds = [...characters, 'you'] as const;
const meterIds = [
  'analytics', 'technical', 'organisation', 'leadership', 'communication', 'empathy', 'business',
  'team', 'leadership_rep', 'publisher', 'players', 'energy', 'burnout', 'motivation',
] as const;
const decisionIds = [
  'k_clarified_brief', 'k_estimates_honest', 'k_owned_the_bug', 'k_told_helen_truth',
  'k_teo_numbers', 'k_weekend_for_ollie', 'k_rated_dana', 'k_dana_promotion_fair', 'k_lead_live_events',
  'fair', 'praised', 'undercut', 'escalated', 'footnote', 'full', 'rebuilt', 'you', 'dana',
  'k_ch2_start', 'k_friend_rules', 'k_sam_asleep', 'k_patch', 'k_allhands', 'k_culprit', 'k_standup', 'k_kostya', 'k_self_review',
  'listen', 'plan', 'dig', 'same', 'favour', 'talk', 'talked', 'reported', 'ignored', 'split', 'delay', 'ship', 'weekend', 'calm', 'offline', 'push', 'process', 'self', 'mediate', 'rule', 'ignore', 'let_go', 'goals', 'extend', 'honest', 'inflate', 'team_first', 'kostya',
] as const;
const roleKeys = new Map([
  ['Junior Data Analyst', 'roleAnalyst'],
  ['Team Lead, Live Events', 'roleLead'],
  ['Deputy Lead, Live Events', 'roleDeputy'],
  ['Data Engineer, Platform', 'roleEngineer'],
] as const);

function humanize(id: string) {
  return id.replaceAll('_', ' ').replace(/^./, (letter) => letter.toUpperCase());
}

export function characterName(id: string, tr = t) {
  const key = characterIds.find((name) => name === id.toLowerCase());
  return key ? tr(key) : id;
}

export function meterLabel(id: string, tr: Translate) {
  const key = meterIds.find((name) => name === id);
  if (key) return tr(key);
  if (id.startsWith('rel_')) return characterName(id.slice(4), tr);
  if (id.startsWith('rom_')) return tr('romanceMeter', { name: characterName(id.slice(4), tr) });
  return humanize(id);
}

export function roleLabel(id: string, tr = t) {
  for (const [role, key] of roleKeys) {
    if (role === id) return tr(key);
  }
  return id;
}

export function decisionLabel(id: string) {
  const key = decisionIds.find((name) => name === id);
  return key ? t(key) : humanize(id.replace(/^k_/, ''));
}

