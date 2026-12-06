import { readFileSync } from 'node:fs';
import { dirname } from 'node:path';
import { Compiler, CompilerOptions } from 'inkjs/full';
import { PosixFileHandler } from 'inkjs/compiler/FileHandler/PosixFileHandler';

export const storyInputs = { en: 'story/main.ink', uk: 'story/uk/main.ink' };
export const storyOutput = (locale) => 'public/story.' + locale + '.json';

export function compileStory(input, { allowWarnings = false } = {}) {
  const options = new CompilerOptions(input, [], true, null, new PosixFileHandler(dirname(input)));
  const compiler = new Compiler(readFileSync(input, 'utf8'), options);
  let story;
  try {
    story = compiler.Compile();
  } catch (error) {
    if (!compiler.errors.length) throw error;
  }
  const problems = allowWarnings ? compiler.errors : [...compiler.errors, ...compiler.warnings];
  if (!story || problems.length) throw new Error(input + ': ' + problems.join('\n'));
  return story.ToJson();
}

