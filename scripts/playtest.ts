import { readFileSync } from 'node:fs';
import { playBots } from './bots.ts';
import { compileStory, storyInputs, storyOutput } from './story-compiler.mjs';

try {
  const fixture = process.argv[2];
  const inputs = fixture ? [['fixture', fixture]] : Object.keys(storyInputs).map((locale) => [locale, storyOutput(locale)]);
  for (const [locale, input] of inputs) {
    // A deliberately broken fixture can emit warnings before runtime checks.
    const compiled = input.endsWith('.ink') ? compileStory(input, { allowWarnings: true }) : readFileSync(input, 'utf8');
    const runs = 200;
    const { branches, endings } = playBots(compiled, runs);
    console.log(locale + ': Completed ' + runs + ' playthroughs.');
    for (const [name, count] of branches) console.log('Branch ' + count + ' · ' + name);
    for (const [name, count] of endings) console.log('Ending ' + count + ' · ' + name);
  }
} catch (error) {
  console.error(error instanceof Error ? error.message : String(error));
  process.exitCode = 1;
}

