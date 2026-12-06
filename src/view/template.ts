import { keyArt } from '../config/scene.ts';

export const template = `
<main>
  <section id="title" class="title-screen" aria-labelledby="game-title">
    <img class="cover-art" src="${import.meta.env.BASE_URL}${keyArt}" alt="">
    <div class="title-menu">
      <h1 id="game-title">Kettlefish</h1>
      <button id="new-game" class="primary">New game</button>
      <button id="continue-game" disabled>Continue</button>
      <div class="title-links">
        <button data-dialog="saves">Saves</button>
        <button data-dialog="settings">Settings</button>
        <button data-dialog="about">About &amp; credits</button>
      </div>
    </div>
  </section>

  <section id="name" class="name-screen" hidden aria-labelledby="name-title">
    <form id="name-form">
      <h1 id="name-title">Your first day</h1>
      <label for="player-name">What should the team call you?</label>
      <input id="player-name" name="player-name" maxlength="32" autocomplete="nickname" required>
      <p>Includes optional romance (non-explicit). You can turn it off in Settings.</p>
      <button type="submit" class="primary">Begin</button>
      <button type="button" data-home>Back to title</button>
    </form>
  </section>

  <section id="scene" class="stage" hidden aria-label="Story scene">
    <header class="hud">
      <button id="status-trigger" type="button" class="status-trigger" data-dialog="status-sheet" aria-label="Open status sheet">
        <span class="career">
          <strong id="role"></strong>
          <span id="chapter"></span>
        </span>
        <span id="wellbeing" class="wellbeing"></span>
      </button>
      <button id="menu-trigger" class="menu-trigger" type="button" data-dialog="scene-menu"
        aria-label="Menu" aria-haspopup="dialog" aria-controls="scene-menu" aria-expanded="false">☰</button>
    </header>
    <dialog id="scene-menu" aria-label="Menu">
      <div class="scene-menu-actions">
        <button type="button" data-dialog="status-sheet">Status</button>
        <button type="button" data-dialog="saves">Saves</button>
        <button type="button" data-dialog="settings">Settings</button>
        <button type="button" data-home>Back to title</button>
      </div>
    </dialog>

    <div class="scenery" id="scenery">
      <div id="background" class="image-layer"></div>
      <div class="cast" id="cast"></div>
    </div>

    <div class="dialogue" id="dialogue" role="region" aria-label="Dialogue">
      <div class="lev-review-header" id="lev-review-header" hidden>
        <img id="lev-review-portrait" alt="" width="54" height="64">
        <h2>Lev’s review</h2>
      </div>
      <div id="speaker" class="speaker" hidden></div>
      <div id="dialogue-scroll" class="dialogue-scroll" tabindex="0" role="group" aria-label="Dialogue text">
        <button id="dialogue-advance" class="dialogue-advance" type="button" aria-label="Advance dialogue">
          <span id="dialogue-text" aria-hidden="true"></span>
        </button>
      </div>
      <span id="advance-hint" class="advance-hint" aria-hidden="true">↓</span>
      <p id="dialogue-accessible" class="sr-only" aria-live="polite"></p>
    </div>
    <div class="scene-actions">
      <div id="choices" class="choices" aria-label="Choices" hidden></div>
      <button id="finish" type="button" data-home hidden>Back to title</button>
    </div>

    <div id="title-card" class="title-card" hidden>
      <div>
        <h2 id="card-heading"></h2>
        <p id="card-text"></p>
        <button id="card-advance" class="primary">Continue</button>
      </div>
    </div>
    <div id="roll" class="roll" role="status" hidden></div>
    <div id="toasts" class="toasts" aria-live="polite"></div>
  </section>

  <dialog id="status-sheet" class="system-dialog" aria-labelledby="status-title">
    <header>
      <h2 id="status-title" tabindex="-1" autofocus>Status sheet</h2>
      <p id="status-role" class="status-role"></p>
      <p id="status-track"></p>
    </header>
    <div id="status-groups" class="system-grid"></div>
    <form method="dialog"><button class="primary">Close</button></form>
  </dialog>

  <dialog id="chapter-report" class="system-dialog" aria-labelledby="report-title">
    <header>
      <p id="report-chapter"></p>
      <h2 id="report-title" tabindex="-1" autofocus>Quarterly report</h2>
    </header>
    <p id="report-history" hidden>This save predates chapter tracking. Only current decisions are available.</p>
    <div id="report-groups" class="system-grid"></div>
    <form method="dialog"><button class="primary">Continue</button></form>
  </dialog>

  <dialog id="settings" aria-labelledby="settings-title">
    <h2 id="settings-title">Settings</h2>
    <div class="settings-fields">
      <label class="setting">Text speed
        <select id="text-speed">
          <option value="slow">Slow</option>
          <option value="normal">Normal</option>
          <option value="fast">Fast</option>
          <option value="instant">Instant</option>
        </select>
      </label>
      <label class="setting">Font size
        <select id="font-size">
          <option value="normal">Normal</option>
          <option value="large">Large</option>
        </select>
      </label>
      <label class="toggle"><input id="auto-advance" type="checkbox"> Auto-advance dialogue</label>
      <label class="toggle"><input id="romance" type="checkbox"> Enable optional romance</label>
    </div>
    <div class="settings-actions">
      <button id="export-play-log" type="button">Export play log</button>
      <button id="reset-save" type="button" class="danger">Reset save</button>
    </div>
    <form method="dialog"><button class="primary">Close</button></form>
  </dialog>

  <dialog id="reset-confirm" aria-labelledby="reset-title" aria-describedby="reset-description">
    <h2 id="reset-title">Reset saves?</h2>
    <p id="reset-description">This deletes your autosave and all three manual slots.</p>
    <form method="dialog">
      <button autofocus>Cancel</button>
      <button id="confirm-reset" type="button" class="danger">Delete saves</button>
    </form>
    <p id="reset-error" role="alert" hidden></p>
  </dialog>

  <dialog id="saves" aria-labelledby="saves-title">
    <h2 id="saves-title">Saves</h2>
    <div id="slots"></div>
    <form method="dialog"><button>Close</button><button type="button" data-home>Back to title</button></form>
  </dialog>

  <dialog id="about" aria-labelledby="about-title">
    <h2 id="about-title">About Kettlefish</h2>
    <p>A visual novel about growing a career in a game studio.</p>
    <p>Story engine powered by Ink and inkjs.</p>
    <form method="dialog"><button>Close</button></form>
  </dialog>
  <p id="message" class="message" role="alert" hidden></p>
</main>`;
