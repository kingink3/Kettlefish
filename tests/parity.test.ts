import { describe, expect, it } from 'vitest';
import { Compiler } from 'inkjs/full';
import { compileStory, storyInputs } from '../scripts/story-compiler.mjs';
import { assertStoryParity } from '../scripts/story-parity.mjs';

describe('compiled story parity', () => {
  it('accepts the existing English and Ukrainian chapters', () => {
    expect(() => assertStoryParity(compileStory(storyInputs.en), compileStory(storyInputs.uk))).not.toThrow();
  });

  it('reports the first differing path when a choice is added', () => {
    expect(() => assertStoryParity(
      compileStory('tests/fixtures/parity-base.ink'),
      compileStory('tests/fixtures/parity-extra-choice.ink'),
    )).toThrow(/Story parity differs at \/root\/.*\/scene\//);
  });

  it('ignores choice prose and tag text while retaining game strings and operations', () => {
    const source = 'VAR role = "Analyst"\n\nPick one. {"Ready"} # title: Evening\n* {role == "Analyst"} [Read]\n    -> END';
    const compile = (ink: string) => new Compiler(ink).Compile().ToJson();
    const en = compile(source);
    expect(() => assertStoryParity(en, compile(source.replace('Pick one.', 'Обери.').replace('Evening', 'Вечір').replace('Ready', 'Готово')
      .replace('[Read]', '[Читати]')))).not.toThrow();
    expect(() => assertStoryParity(en, compile(source.replace('= "Analyst"', '= "Engineer"'))))
      .toThrow(/Story parity differs at \/root\//);
    expect(() => assertStoryParity(en, compile(source.replace('== "Analyst"', '== "Engineer"'))))
      .toThrow(/Story parity differs at \/root\//);
  });
});

