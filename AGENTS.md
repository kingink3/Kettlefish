# Instructions for Codex and other coding agents

«Kettlefish» - a visual novel about a career in a game studio (web + Telegram Mini App).
The project is tracked in the owner's Lab repo (`project-20261205-judgement-novel`); this repo holds code, story and art only.

- **Read `SPEC.md` first.** It is the source of truth: Ink conventions (tags), game state, screens, tests.
- **Never push to `main`.** Work on the branch named in the task prompt (`codex/…`) and open a PR with the task id (`cx-…`) in the title. Commit and push after each major step - Codex chats can hit their length limit.
- **Do not write story content** in `story/` except `story/demo.ink`, `story/lib/*.ink` helpers and test fixtures. Chapters are written outside Codex.
- **Do not edit or regenerate art** in `assets/` unless a task says so. `*.manifest.json` files record how each image was generated.
- No runtime network calls except those allowed in SPEC §9; no analytics senders, accounts, backend, payments, bot tokens or secrets.
- Before finishing: `npm ci && npm run story && npm test && npm run playtest:bots && npm run build` must pass (once these scripts exist). Say in the PR what you checked and at which screen sizes.
- Game text and UI: English. Use only the short hyphen `-` in all text (UI, story, docs shown to players), never `-` or `-`. PR descriptions may be in English.
