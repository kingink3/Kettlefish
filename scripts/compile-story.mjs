import { mkdirSync, readFileSync, writeFileSync } from 'node:fs';
import { dirname, resolve } from 'node:path';
import { Compiler, CompilerOptions } from 'inkjs/full';
import { PosixFileHandler } from 'inkjs/compiler/FileHandler/PosixFileHandler';

// KETTLEFISH_STORY=story/demo-main.ink builds the engine demo (browser tests).
const input = process.env.KETTLEFISH_STORY || 'story/main.ink';
const output = 'public/story.json';
const options = new CompilerOptions(input, [], true, null, new PosixFileHandler(dirname(input)));
const compiler = new Compiler(readFileSync(input, 'utf8'), options);
let story;
try {
  story = compiler.Compile();
} catch (error) {
  if (compiler.errors.length === 0) throw error;
}
if (!story || compiler.errors.length || compiler.warnings.length) {
  throw new Error([...compiler.errors, ...compiler.warnings].join('\n'));
}
mkdirSync(dirname(output), { recursive: true });
writeFileSync(output, story.ToJson());
console.log('Compiled ' + input + ' → ' + resolve(output));
