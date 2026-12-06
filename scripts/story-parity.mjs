function tokenAfterBlock(container, start) {
  const opener = container[start];
  const closer = '/' + opener;
  let depth = 1;
  for (let index = start + 1; index < container.length; index++) {
    if (container[index] === opener) depth++;
    if (container[index] === closer && --depth === 0) return container[index + 1];
  }
}

function countChoiceStrings(container, start) {
  const choice = tokenAfterBlock(container, start);
  if (!choice || typeof choice !== 'object' || !Object.hasOwn(choice, '*')) return 0;
  // ChoicePoint flags 2 and 4 indicate its start and choice-only text.
  return Number(!!(choice.flg & 2)) + Number(!!(choice.flg & 4));
}

// Ink saves contain container paths and instruction offsets. Keep every slot
// in the compiled tree and compare the opcodes and operands at that position.
function normalizeContainer(container, inheritedMode) {
  let mode = inheritedMode;
  let tagDepth = 0;
  const modes = [];
  let choiceStrings = 0;
  return container.map((token, index) => {
    if (token === 'ev') {
      if (!modes.length) choiceStrings = countChoiceStrings(container, index);
      modes.push(mode);
      mode = 'logic';
    } else if (token === 'str') {
      const choiceText = choiceStrings > 0 && mode === 'logic' && modes.length === 1;
      if (choiceText) choiceStrings--;
      modes.push(mode);
      mode = choiceText || tokenAfterBlock(container, index) === 'out' ? 'prose' : 'literal';
    } else if (token === '/ev' || token === '/str') {
      mode = modes.pop() ?? inheritedMode;
    } else if (token === '#') {
      tagDepth++;
    } else if (token === '/#') {
      tagDepth--;
    } else if (typeof token === 'string' && token.startsWith('^')) {
      if (tagDepth > 0 || mode === 'prose') return '^';
    } else if (Array.isArray(token)) {
      return normalizeContainer(token, tagDepth > 0 ? 'prose' : mode);
    } else if (token && typeof token === 'object') {
      // Named child containers are independent code blocks. A legacy tag
      // object carries its display text directly in the "#" property.
      return Object.fromEntries(Object.entries(token).map(([key, value]) => [
        key, key === '#' ? '' : Array.isArray(value) ? normalizeContainer(value, 'prose') : value,
      ]));
    }
    return token;
  });
}

function firstDifference(en, uk, path) {
  if (Object.is(en, uk)) return;
  if (en && uk && typeof en === 'object' && typeof uk === 'object' && Array.isArray(en) === Array.isArray(uk)) {
    for (const key of new Set([...Object.keys(en), ...Object.keys(uk)])) {
      const difference = firstDifference(en[key], uk[key], path + '/' + key);
      if (difference) return difference;
    }
    return;
  }
  return { path, en, uk };
}

export function assertStoryParity(enJson, ukJson) {
  const normalize = (json) => {
    const story = JSON.parse(json);
    return { ...story, root: normalizeContainer(story.root, 'prose') };
  };
  const difference = firstDifference(normalize(enJson), normalize(ukJson), '');
  if (!difference) return;
  const describe = (value) => value === undefined ? 'missing' : JSON.stringify(value).slice(0, 120);
  throw new Error('Story parity differs at ' + difference.path
    + ' (en: ' + describe(difference.en) + ', uk: ' + describe(difference.uk) + ')');
}

