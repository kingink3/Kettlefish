export const characters = ['marta', 'dana', 'helen', 'rina', 'viktor', 'ollie', 'sam', 'teo', 'lev'] as const;
export const characterNames: Record<string, string> = {
  marta: 'Marta', dana: 'Dana', helen: 'Helen', rina: 'Rina', viktor: 'Viktor',
  ollie: 'Ollie', sam: 'Sam', teo: 'Teo', lev: 'Lev',
};

type Group = 'Skills' | 'Factions' | 'Wellbeing' | 'Relationships' | 'Romance';

function group(group: Group, min: number, max: number, entries: string[][]) {
  return entries.map(([id, label, icon]) => ({ id, label, min, max, icon, group }));
}

export const meters = [
  ...group('Skills', 0, 10, [
    ['analytics', 'Analytics', '▥'], ['technical', 'Technical', '⌘'],
    ['organisation', 'Organisation', '☷'], ['leadership', 'Leadership', '⚑'],
    ['communication', 'Communication', '◈'], ['empathy', 'Empathy', '♡'],
    ['business', 'Business', '▤'],
  ]),
  ...group('Factions', 0, 100, [
    ['team', 'Team', '◈'], ['leadership_rep', 'Leadership reputation', '⚑'],
    ['publisher', 'Publisher', '▤'], ['players', 'Players', '♟'],
  ]),
  ...group('Wellbeing', 0, 100, [
    ['energy', 'Energy', 'ϟ'], ['burnout', 'Burnout', '▲'], ['motivation', 'Motivation', '✦'],
  ]),
  ...group('Relationships', -5, 5, characters.map((id) => ['rel_' + id, characterNames[id], '◇'])),
  ...group('Romance', -1, 3, characters.filter((id) => id !== 'helen' && id !== 'lev')
    .map((id) => ['rom_' + id, characterNames[id] + ' romance', '♡'])),
];

export const meterById = new Map(meters.map((meter) => [meter.id, meter]));
export const wellbeing = meters.filter((meter) => meter.group === 'Wellbeing');

export function labelFor(id: string) {
  return meterById.get(id)?.label ?? id.replaceAll('_', ' ').replace(/^./, (letter) => letter.toUpperCase());
}
