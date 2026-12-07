import { existsSync, mkdirSync, readdirSync, writeFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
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


// Index of optional pose/outfit art, so the scene picks the most specific portrait that exists (SPEC 6.3).
function webpFiles(dir) {
  if (!existsSync(dir)) return [];
  return readdirSync(dir, { withFileTypes: true }).flatMap((entry) => {
    const path = join(dir, entry.name);
    if (entry.isDirectory()) return webpFiles(path);
    return entry.name.endsWith('.webp') ? [path.split('\\').join('/')] : [];
  });
}
const variants = webpFiles('assets/characters/variants').sort();
writeFileSync('src/config/portrait-variants.json', JSON.stringify(variants, null, 2) + '\n');
console.log('Indexed ' + variants.length + ' portrait variants');
