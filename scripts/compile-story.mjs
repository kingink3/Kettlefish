import { mkdirSync, writeFileSync } from 'node:fs';
import { dirname } from 'node:path';
import { compileStory, storyInputs, storyOutput } from './story-compiler.mjs';

// The browser layout suite still uses the English engine demo.
const demo = process.env.KETTLEFISH_STORY;
const builds = Object.entries(storyInputs).map(([locale, input]) => {
  const source = demo || input;
  return { source, output: storyOutput(locale), compiled: compileStory(source) };
});
for (const { source, output, compiled } of builds) {
  mkdirSync(dirname(output), { recursive: true });
  writeFileSync(output, compiled);
  console.log('Compiled ' + source + ' to ' + output);
}

