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
  'k_milestone', 'k_showcase', 'k_dupe', 'k_ollie_bonus', 'k_installs', 'k_sam_memo', 'k_wiki', 'k_blackout', 'k_cancel',
  'ms_contract', 'ms_contract_failed', 'ms_concede', 'ms_escalate', 'sc_real', 'sc_scripted', 'sc_crunch', 'dupe_rollback', 'dupe_bans', 'dupe_quiet', 'ob_bonus_rule', 'ob_rules', 'ob_quiet', 'in_teach', 'in_takeover', 'in_as_is', 'memo_correct', 'memo_quiet', 'memo_cover', 'wiki_talk', 'wiki_buddy', 'wiki_tough', 'bo_office', 'bo_scope', 'bo_shifts', 'cx_both', 'cx_lost', 'cx_own', 'cx_defend',
  'k_ollie_way', 'k_dana_sprint', 'k_loophole', 'k_sam_offer', 'k_lighthouse', 'k_netcode', 'k_oncall', 'k_mirror', 'k_ai_team',
  'ow_design', 'ow_replace', 'ow_defend', 'ds_honest', 'ds_cover', 'ds_demote', 'lh_metric', 'lh_punish', 'lh_ignore', 'so_fight', 'so_blessing', 'so_title', 'lh_sunset', 'lh_failed', 'lh_keep', 'lh_behind', 'nc_split', 'nc_full', 'nc_event', 'oc_rota', 'oc_rest', 'oc_job', 'mr_public', 'mr_coach', 'mr_dismiss', 'ai_pilot', 'ai_refuse', 'ai_execute',
  'k_mira_deal', 'k_kickback', 'k_crates', 'k_combat', 'k_statues', 'k_process', 'k_promise', 'k_raise',
  'md_negotiated', 'md_lost', 'md_accept', 'md_self', 'kb_discount', 'kb_company', 'kb_quiet', 'cr_direct', 'cr_careful', 'cr_full', 'cb_month', 'cb_cut', 'cb_lock', 'st_delay', 'st_sort', 'st_ship', 'pr_demo', 'pr_trial', 'pr_pavlo', 'pm_honour', 'pm_date', 'pm_later', 'rs_split', 'rs_one', 'rs_both',
] as const;
const roleKeys = new Map([
  ['Junior Data Analyst', 'roleAnalyst'],
  ['Team Lead, Live Events', 'roleLead'],
  ['Deputy Lead, Live Events', 'roleDeputy'],
  ['Data Engineer, Platform', 'roleEngineer'],
  ['Head of Delivery', 'roleHeadDelivery'],
  ['Head of Data', 'roleHeadData'],
  ['Studio Founder', 'roleFounder'],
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

