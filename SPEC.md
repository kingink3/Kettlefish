# Kettlefish - visual novel engine v1 (spec)

Project: `project-20261205-judgement-novel` · Repo: `kingink3/Kettlefish` · Status: v1 spec, 2026-12-06
Game language: **English**. Story bible and cases: claude.ai Project «Lab» (`ideas/2026-11-27-pm-judgment-*.md`).

---

## 1. What we are building

A browser visual novel (also opened as a Telegram Mini App) about a career in the game studio **Kettlefish**. The player starts as a junior data analyst on the live-ops team and grows into a **management** or an **engineering** career. Choices change skills, standing with factions, wellbeing (energy, burnout, motivation) and relationships, including romance. After each episode the mentor **Lev** reviews the decision.

v1 = the engine plus one demo scene. The first content for testers - **Prologue + Chapter 1** (~30-40 min, ending in the track choice) - is written separately in Ink by Claude and dropped into `story/`.

## 2. Owner decisions (2026-11-27 … 2026-12-06)

- Narrative format: **Ink** (inkle), run with **inkjs**. The story is plain `.ink` text; the engine is a thin renderer + game-state UI.
- Career tracks after Chapter 1: **Management** (team lead → head of department → director) and **Engineering** (senior → tech lead → staff/principal → CTO). Shared events are played from the role of your track.
- Wellbeing: **energy + burnout + motivation** (§4.3).
- Social life matters: evening/weekend choices (study vs rest vs pub/karaoke with someone) unlock later events inside the chapter.
- **Romance** is part of the game (not an option - owner decision 2026-12-07) and adult. Relationships inside a team or across the hierarchy are **not** a problem in this world (owner decision 2026-12-06): no disclosure or conflict-of-interest dilemmas. Intimate scenes stop at the door: a drink inside is fine, then the scene ends; the build-up may be tasteful and lightly suggestive; nothing explicit.
- **Text style:** use only the short hyphen `-` in all game text, never the long dash `-` or `-` (owner decision 2026-12-06).
- No paid choices; a reasonable baseline option is always available; failure is soft (you can be fired - the story continues elsewhere).
- Platform: static web app (GitHub Pages) + Telegram Mini App from the same build. No backend in v1.
- Art: Style A painterly portraits, 9 characters × 4 expressions, 15 backgrounds (already in Lab `assets/judgement-novel/`; copied to this repo as WebP).

## 3. Out of scope for v1

Accounts, backend, payments, sound/voice (a simple optional background loop is fine later), Ukrainian localisation, the AI judge for free-text answers, chapters 2-5 content.

---

## 4. Game state

All state lives in **Ink variables** (single source of truth, saved with the Ink state). The engine reads them for the HUD and the reports, and only writes the variables listed in §5.4. Meters are defined in `src/config/meters.ts` (id, label, min, max, icon, group) so the HUD is data-driven.

### 4.1 Skills (0-10)
`analytics`, `technical`, `organisation`, `leadership`, `communication`, `empathy`, `business`.

### 4.2 Factions (0-100, start 50)
`team`, `leadership_rep`, `publisher`, `players`. Extremes are risky both ways (story decides).

### 4.3 Wellbeing (0-100)
- `energy` - spent by hard decisions and overtime, restored by rest, evenings, weekends.
- `burnout` - accumulates: +5 each time an episode ends with `energy < 20` (+10 if `energy < 10`), plus story effects (`strain(n)` on overwork: late nights, working weekends, crunch, on-call). Reduced only by real rest (vacation, weekend off, therapy-like conversations). At ≥ 50 the HUD warns; at ≥ 80 the story may trigger a burnout event (the Ink decides).
- `motivation` - grows with meaning, recognition, learning and good relationships; falls with unfairness, pointless work, being ignored. Low motivation (< 30) halves skill gains (Ink function `gain(skill, n)` reads it); high (> 70) adds +1 on learning.
- Ink helper functions in `story/lib/state.ink`: `gain(skill, n)`, `spend_energy(n)`, `rest(n)`, `clamp`, `rep(faction, n)`, `rel(char, n)`.

### 4.4 Career track
`track` = `none` | `management` | `engineering` (chosen at the end of Chapter 1; available options depend on skills); `role` = free text shown in the HUD (e.g. “Junior Data Analyst”).

### 4.5 Relationships and romance
For each of `marta, dana, helen, rina, viktor, ollie, sam, teo, lev`:
- `rel_<id>` - affinity −5…+5;
- `rom_<id>` - romance stage `0 none, 1 spark, 2 dating, 3 partners, -1 ended` (only for characters the story allows; Lev and Helen are not romanceable in Season 1);
- flags in Ink (e.g. `karaoke_with_ollie`, `dating_known_at_work`).
Rules the content must follow (the engine only displays): all characters are adults; dating a teammate, your report or your boss causes no dilemma by itself; intimate scenes stop at the door (a drink inside is fine). Romance is always on: there is no Settings toggle; the engine always sets Ink variable `romance_enabled` to true (kept for old saves and `{romance_enabled: …}` guards).

### 4.6 Flags and time
Ink booleans for key decisions (e.g. `dana_promotion_fair`). `chapter`, `episode`, `day` variables for the HUD.

---

## 5. Ink conventions (contract between story and engine)

### 5.1 Line tags
| Tag | Meaning |
|---|---|
| `# bg: openspace_day` | Set background (file `assets/backgrounds/bg_<id>.webp`) with a crossfade. A different background is a new place: all portraits leave (show them again on the new background), and the background stays alone for 1 s before the cast and the text fade in; a tap skips the pause |
| `# show: marta pleased left` | Show/replace a character portrait (`assets/characters/<char>_<emotion>.webp`), position `left` / `center` / `right` - see §6.3 on portrait cards |
| `# show: marta pleased left pose=arms_crossed outfit=evening` | Optional `pose=` and `outfit=` (asset ids, each at most once). The scene shows the most specific art that exists: `assets/characters/variants/<char>/<outfit>/<pose>/<emotion>.webp`, then `<outfit>/default/`, then `default/<pose>/`, then the base portrait (which must exist). `npm run story` indexes variants into `src/config/portrait-variants.json`. Romance scenes use their own outfits/poses this way |
| `# hide: marta` / `# hide: all` | Remove sprite(s) |
| `# speaker: Marta` | Speaker name for the line (omit = narration; `You` for the player) |
| `# lev` | This block is Lev’s review: render in the review panel (parchment card) until the next untagged-for-lev line |
| `# chapter_end: 1` | Show the chapter report (§6.4), then continue |
| `# title: Chapter 1 - The Analyst` | Full-screen title card |
| `# toast: +1 Analytics` | Small floating notice. Meter changes are never announced: the player must not learn which choice moved which meter (owner decision 2026-12-07) |
| `# evening` | The next choice set is an evening/weekend activity menu - render as activity cards with icons |
| `# event: <name>` | Analytics marker (§7) |

### 5.2 Choice tags (inkjs choice tags)
| Tag | Meaning |
|---|---|
| `# req: analytics>=4` (several allowed, AND) | If unmet: show the option **disabled** with its requirement (“Analytics 4”) |
| `# check: communication 4` | Push-your-luck option: shown with a chance; on pick the engine rolls (§5.3) |
| `# cost: energy 10` | Shows the cost on the option; the option is disabled ("Not enough Energy") while the meter is below the cost |
| `# icon: study|rest|social|romance|work` | Icon for evening cards |
| `# romance` | Marks a romance option (always shown now; kept for content tagging) |
| `# last` | Keeps the option at the bottom of the list. Use it only for hub menus (“Ask Lev first”), never to hint at an answer |

### 5.2a Choice order
The scene shows choices in a shuffled order (`Game.shuffledChoices`), so the position never hints at the better answer. The order is stable within a playthrough: it depends on the Ink story seed (saved) and the option's path, so saves, language switches and hub menus keep it. Write options in any order; only `# last` is pinned.

### 5.3 Checks (push your luck)
Chance = 50% − 10% × missing points + 10% if Ink variable `ally_in_scene` is true; clamped to 10-90%. One check per episode (Ink guards it). Before continuing, the engine writes `check_result` (true/false) and `check_chance` into Ink, then chooses the option; the Ink branch reads `check_result`. Show the roll result for ~1 s. Seeded RNG per save so reloading does not re-roll.

### 5.4 Variables the engine writes
`player_name` (asked at start), `romance_enabled`, `check_result`, `check_chance`. Nothing else.

### 5.5 Build
`story/main.ink` includes all chapters and `story/lib/*.ink`. Compiled with the inkjs compiler at build time (`npm run story`) into `public/story.json`; compile errors and warnings fail the build.

---

## 6. Screens

1. **Title** - key art `keyart_driftline`, New game / Continue / Settings / About & credits.
2. **Name entry** (first launch) + a one-line content notice: “Includes romance (non-explicit).”
3. **Scene** - background, up to 3 characters as **portrait cards**, dialogue box (speaker name plate, typewriter text with tap-to-complete, tap to advance), choices list (disabled ones greyed with requirement, check ones show “Chance 60%”; a cost is shown only when it locks the choice - “Not enough Energy”), evening cards for `# evening`. Top HUD: role (up to two lines), energy + burnout + motivation mini-bars, each with an icon and a text label (no chapter/episode number); tap opens the **Status sheet**. The menu button stays inside the HUD.
4. **Status sheet** - skills, factions, wellbeing, track/role, relationships (affinity hearts/handshake icons; romance stage shown only if > 0).
5. **Chapter report** (`# chapter_end`) - “Quarterly report”: changes in skills, factions, wellbeing and relationships since the chapter started, key decisions taken (flags whose name starts with `k_`), then continue.
6. **Lev review panel** - distinct visual treatment (Lev portrait + parchment card).
7. **Settings** - language, gender (UK), text speed, auto-advance, reset save (confirm), font size (normal/large). No romance toggle.
8. **Save/load** - autosave after every choice; 3 manual slots; Continue loads autosave.

Mobile-first (390×844 portrait is the main target; on wide screens the stage is centred 16:9 with sprites larger). Telegram: respect safe areas and `Telegram.WebApp` theme only for the frame, not the art.

**Portrait cards (v1).** The character art is painted on a plain warm-grey background, not cut out. Show each character as a framed portrait card (rounded corners, soft shadow, thin frame in the character’s accent colour, name plate), anchored at the bottom of the stage and laid out side by side without overlap (left, center, right order); cards grow when fewer characters are on stage (1: large, 2: medium, 3: smaller) and never exceed the stage height; the speaking character’s card is at full brightness, others are dimmed (never see-through). Swap expressions with a quick crossfade. Cut-out sprites with transparency are a later art task; keep the renderer able to switch to `sprite` mode via config.

## 7. Analytics (local only in v1)

Event bus with events `start`, `choice` (episode, choice text hash, option index), `check` (skill, chance, result), `chapter_end`, `quit` (visibility hidden), `return`. v1 stores them in `localStorage` (ring buffer of 500) and exposes **Settings → Export play log** (downloads JSON) so testers can send it. No network calls. A later task will add a sender.

## 8. Telegram Mini App

Load `telegram-web-app.js` only when opened inside Telegram (`window.Telegram?.WebApp`); call `ready()`, `expand()`, use the BackButton for menus. The same build works in a normal browser. No bot code in this repo yet.

## 9. Tech

- Vite + TypeScript, no UI framework (or Preact if needed), inkjs 2.x.
- Assets as WebP: characters 1024×1536 (sprites ≤ 350 KB), backgrounds 16:9 (≤ 400 KB); lazy-load per scene, preload the next scene’s assets.
- Tests (Vitest): check-chance maths, meter clamping/auto-toasts, tag parsing, save/load round-trip, requirement parsing.
- **Story fuzzer** `npm run playtest:bots`: plays `story.json` 200 times with random choices (and random check results) and fails on: dead ends, missing assets referenced by tags, unknown tags, variables out of range. Prints how often each ending/branch was reached. This is the main content QA tool.
- CI on PRs: `npm ci && npm run story && npm test && npm run playtest:bots && npm run build`. Pages deploy from main.
- No runtime network calls except Google Fonts (optional) and `telegram-web-app.js` inside Telegram.

## 10. Design

Matches the Style A art: warm, grounded, modern office; muted palette (warm greys, olive, burgundy accents), clean sans for UI (e.g. Inter / Source Sans 3), readable serif or humanist sans for dialogue; dialogue text ≥ 18 px on mobile, contrast ≥ 4.5:1; subtle transitions ≤ 300 ms, off under `prefers-reduced-motion`.

## 11. Demo story (part of the engine task)

`story/demo.ink`, 3-5 minutes, exercising every tag: Marta at `openspace_day` asks for a report → a choice with `req`, one with `check`, one with `cost` → an `# evening` menu (study / rest / karaoke with Ollie with `# romance` follow-up line) → next morning event that only appears if you went to karaoke → Lev review → `# chapter_end: 0`. Placeholder dialogue is fine; it will be replaced by the real Prologue.

## 12. Acceptance criteria (engine task)

1. Demo plays start→end at 390×844 and 1300×800 in Chrome and iPhone Safari; continue after reload restores the exact line.
2. All tags in §5 work; requirement/check/cost display as specified; check odds match §5.3 (unit tests).
3. Status sheet, chapter report, Lev panel, settings work; romance options are always available.
4. `npm run playtest:bots` passes on the demo and fails on a deliberately broken fixture (dead end / missing asset).
5. Opens inside Telegram as a Mini App without errors (owner checks; code path guarded).
6. CI green; Pages workflow deploys from main.

### Adding a character
1. Add the id to `characters` in `src/config/meters.ts` (creates `rel_<id>` and, unless excluded there, `rom_<id>`), and matching `VAR rel_<id>` / `VAR rom_<id>` in `story/lib/state.ink`.
2. Add the display name to `characterIds` in `src/i18n/labels.ts` and to `en.ts` / `uk.ts`; add an accent colour in `src/config/scene.ts`.
3. Add base art `assets/characters/<id>_{neutral,pleased,worried,angry}.webp` with a `<id>.manifest.json`; optional pose/outfit variants as in the `show` tag above.
