import { readFileSync } from 'node:fs';
import { dirname } from 'node:path';
import { Compiler, CompilerOptions } from 'inkjs/full';
import { PosixFileHandler } from 'inkjs/compiler/FileHandler/PosixFileHandler';
import { playBots } from './bots.ts';

try {
  const input = process.argv[2] ?? 'public/story.json';
  let compiled = readFileSync(input, 'utf8');
  // Fixture mode allows runtime checks even if a deliberately broken fixture emits compile warnings.
  if (input.endsWith('.ink')) {
    const options = new CompilerOptions(input, [], true, null, new PosixFileHandler(dirname(input)));
    compiled = new Compiler(compiled, options).Compile().ToJson();
  }
  const runs = 200;
  const { branches, endings } = playBots(compiled, runs);
  console.log('Completed ' + runs + ' playthroughs.');
  for (const [name, count] of branches) console.log('Branch ' + count + ' · ' + name);
  for (const [name, count] of endings) console.log('Ending ' + count + ' · ' + name);
} catch (error) {
  console.error(error instanceof Error ? error.message : String(error));
  process.exitCode = 1;
}
