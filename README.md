# Kettlefish

A visual novel about growing a career in a game studio - from junior analyst into management or engineering.
Choices shape your skills, your standing with the team, leadership, the publisher and the players, your energy, burnout and motivation - and your relationships.

Spec: [`SPEC.md`](SPEC.md) · Art: [`assets/`](assets/) (Style A, painterly)

## Development

Use Node 20.19 or later.

```sh
npm ci
npm run dev
```

The Ink entry points are `story/main.ink` (English) and `story/uk/main.ink` (Ukrainian). Run `npm run story` to rebuild `public/story.en.json` and `public/story.uk.json`. Run `npm run story:parity` to verify that both builds use the same Ink structure and can share save positions.

```sh
npm run story
npm run story:parity
npm test
npm run playtest:bots
npm run build
```

The bot playtest reports the branches and endings reached in 200 runs per language. To try a broken story, run `npm run playtest:bots -- tests/fixtures/dead-end.ink` or replace the filename with `missing-asset.ink`. Both commands should exit with an error.

Run `npx playwright install chromium webkit` and `npm run test:browser` after building to play the demo against the production bundle at mobile and desktop sizes.

The Pages workflow deploys `dist/` from `main`. Set the Pages publishing source to GitHub Actions in the repository settings.
