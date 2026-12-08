export const characters = ['marta', 'dana', 'helen', 'rina', 'viktor', 'ollie', 'sam', 'teo', 'lev', 'kostya', 'ira', 'anton', 'mira'] as const;
/** Characters the story never romances (no rom_<id> meter). */
const notRomanceable: readonly string[] = ['helen', 'lev', 'kostya', 'ira', 'anton', 'mira'];
type Group = 'Skills' | 'Factions' | 'Wellbeing' | 'Relationships' | 'Romance';

function group(group: Group, min: number, max: number, entries: readonly (readonly [string, string])[]) {
  return entries.map(([id, icon]) => ({ id, min, max, icon, group }));
}

export const meters = [
  ...group('Skills', 0, 10, [
    ['analytics', '▥'], ['technical', '⌘'],
    ['organisation', '☷'], ['leadership', '⚑'],
    ['communication', '◈'], ['empathy', '♡'],
    ['business', '▤'],
  ]),
  ...group('Factions', 0, 100, [
    ['team', '◈'], ['leadership_rep', '⚑'],
    ['publisher', '▤'], ['players', '♟'],
  ]),
  ...group('Wellbeing', 0, 100, [
    ['energy', 'ϟ'], ['burnout', '▲'], ['motivation', '✦'],
  ]),
  ...group('Relationships', -5, 5, characters.map((id) => ['rel_' + id, '◇'] as const)),
  ...group('Romance', -1, 3, characters.filter((id) => !notRomanceable.includes(id))
    .map((id) => ['rom_' + id, '♡'] as const)),
];

export const meterById = new Map(meters.map((meter) => [meter.id, meter]));
export const wellbeing = meters.filter((meter) => meter.group === 'Wellbeing');

