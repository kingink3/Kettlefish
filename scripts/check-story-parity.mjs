import { compileStory, storyInputs } from './story-compiler.mjs';
import { assertStoryParity } from './story-parity.mjs';

try {
  assertStoryParity(compileStory(storyInputs.en), compileStory(storyInputs.uk));
  console.log('English and Ukrainian Ink trees have structural parity.');
} catch (error) {
  console.error(error instanceof Error ? error.message : String(error));
  process.exitCode = 1;
}

