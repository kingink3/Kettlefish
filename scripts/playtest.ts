import { readFileSync } from 'node:fs';
import { playBots } from './bots.ts';
import { compileStory, storyOutput } from './story-compiler.mjs';

try {
  const fixture = process.argv[2];
  const locales = fixture ? ['en'] as const : ['en', 'uk'] as const;
  for (const locale of locales) {
    const input = fixture ?? storyOutput(locale);
    // A deliberately broken fixture can emit warnings before runtime checks.
    const compiled = input.endsWith('.ink') ? compileStory(input, { allowWarnings: true }) : readFileSync(input, 'utf8');
    const runs = 200;
    const { branches, endings } = playBots(compiled, runs, locale);
    console.log((fixture ?? locale) + ': Completed ' + runs + ' playthroughs.');
    for (const [name, count] of branches) console.log('Branch ' + count + ' · ' + name);
    for (const [name, count] of endings) console.log('Ending ' + count + ' · ' + name);
  }
} catch (error) {
  console.error(error instanceof Error ? error.message : String(error));
  process.exitCode = 1;
}

