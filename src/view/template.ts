import { keyArt } from '../config/scene.ts';

import { t, type StaticKey } from '../i18n/index.ts';

export const template = `
<main>
  <section id="title" class="title-screen" aria-labelledby="game-title">
    <img class="cover-art" src="${import.meta.env.BASE_URL}${keyArt}" alt="">
    <div class="title-menu">
      <h1 id="game-title" data-i18n="gameTitle"></h1>
      <button id="new-game" class="primary" data-i18n="newGame"></button>
      <button id="continue-game" disabled data-i18n="continue"></button>
      <div class="title-links">
        <button data-dialog="saves" data-i18n="saves"></button>
        <button data-dialog="settings" data-i18n="settings"></button>
        <button data-dialog="about" data-i18n="credits"></button>
      </div>
    </div>
  </section>

  <section id="name" class="name-screen" hidden aria-labelledby="name-title">
    <form id="name-form" novalidate>
      <h1 id="name-title" data-i18n="firstDay"></h1>
      <label for="player-name" data-i18n="namePrompt"></label>
      <input id="player-name" name="player-name" maxlength="32" autocomplete="nickname" required>
      <label id="name-gender-field" class="setting" hidden><span data-i18n="gender"></span>
        <select id="name-gender">
          <option value="masculine" data-i18n="masculine"></option>
          <option value="feminine" data-i18n="feminine"></option>
        </select>
      </label>
      <p data-i18n="romanceNotice"></p>
      <button type="submit" class="primary" data-i18n="begin"></button>
      <button type="button" data-home data-i18n="home"></button>
    </form>
  </section>

  <section id="scene" class="stage" hidden data-i18n-aria="scene">
    <header class="hud">
      <button id="status-trigger" type="button" class="status-trigger" data-dialog="status-sheet" data-i18n-aria="openStatus">
        <span class="career">
          <strong id="role"></strong>
          <span id="chapter"></span>
        </span>
        <span id="wellbeing" class="wellbeing"></span>
      </button>
      <button id="menu-trigger" class="menu-trigger" type="button" data-dialog="scene-menu"
        data-i18n-aria="menu" aria-haspopup="dialog" aria-controls="scene-menu" aria-expanded="false">☰</button>
    </header>
    <dialog id="scene-menu" data-i18n-aria="menu">
      <div class="scene-menu-actions">
        <button type="button" data-dialog="status-sheet" data-i18n="status"></button>
        <button type="button" data-dialog="saves" data-i18n="saves"></button>
        <button type="button" data-dialog="settings" data-i18n="settings"></button>
        <button type="button" data-home data-i18n="home"></button>
      </div>
    </dialog>

    <div class="scenery" id="scenery">
      <div id="background" class="image-layer"></div>
      <div class="cast" id="cast"></div>
    </div>

    <div class="dialogue" id="dialogue" role="region" data-i18n-aria="dialogue">
      <div class="lev-review-header" id="lev-review-header" hidden>
        <img id="lev-review-portrait" alt="" width="54" height="64">
        <h2 data-i18n="levReview"></h2>
      </div>
      <div id="speaker" class="speaker" hidden></div>
      <div id="dialogue-scroll" class="dialogue-scroll" tabindex="0" role="group" data-i18n-aria="dialogueText">
        <button id="dialogue-advance" class="dialogue-advance" type="button" data-i18n-aria="advanceDialogue">
          <span id="dialogue-text" aria-hidden="true"></span>
        </button>
      </div>
      <span id="advance-hint" class="advance-hint" aria-hidden="true">↓</span>
      <p id="dialogue-accessible" class="sr-only" aria-live="polite"></p>
    </div>
    <div class="scene-actions">
      <div id="choices" class="choices" data-i18n-aria="choices" hidden></div>
      <button id="finish" type="button" data-home hidden data-i18n="home"></button>
    </div>

    <div id="title-card" class="title-card" hidden>
      <div>
        <h2 id="card-heading"></h2>
        <p id="card-text"></p>
        <button id="card-advance" class="primary" data-i18n="continue"></button>
      </div>
    </div>
    <div id="roll" class="roll" role="status" hidden></div>
    <div id="toasts" class="toasts" aria-live="polite"></div>
  </section>

  <dialog id="status-sheet" class="system-dialog" aria-labelledby="status-title">
    <header>
      <h2 id="status-title" tabindex="-1" autofocus data-i18n="statusSheet"></h2>
      <p id="status-role" class="status-role"></p>
      <p id="status-track"></p>
    </header>
    <div id="status-groups" class="system-grid"></div>
    <form method="dialog"><button class="primary" data-i18n="close"></button></form>
  </dialog>

  <dialog id="chapter-report" class="system-dialog" aria-labelledby="report-title">
    <header>
      <p id="report-chapter"></p>
      <h2 id="report-title" tabindex="-1" autofocus data-i18n="quarterlyReport"></h2>
    </header>
    <p id="report-history" hidden data-i18n="reportHistory"></p>
    <div id="report-groups" class="system-grid"></div>
    <form method="dialog"><button class="primary" data-i18n="continue"></button></form>
  </dialog>

  <dialog id="settings" aria-labelledby="settings-title">
    <h2 id="settings-title" data-i18n="settings"></h2>
    <div class="settings-fields">
      <label class="setting"><span data-i18n="language"></span>
        <select id="language">
          <option value="en" data-i18n="english"></option>
          <option value="uk" data-i18n="ukrainian"></option>
        </select>
      </label>
      <label class="setting"><span data-i18n="gender"></span>
        <select id="settings-gender">
          <option value="masculine" data-i18n="masculine"></option>
          <option value="feminine" data-i18n="feminine"></option>
        </select>
      </label>
      <label class="setting"><span data-i18n="textSpeed"></span>
        <select id="text-speed">
          <option value="slow" data-i18n="slow"></option>
          <option value="normal" data-i18n="normalSpeed"></option>
          <option value="fast" data-i18n="fast"></option>
          <option value="instant" data-i18n="instant"></option>
        </select>
      </label>
      <label class="setting"><span data-i18n="fontSize"></span>
        <select id="font-size">
          <option value="normal" data-i18n="normalSize"></option>
          <option value="large" data-i18n="large"></option>
        </select>
      </label>
      <label class="toggle"><input id="auto-advance" type="checkbox"> <span data-i18n="autoAdvance"></span></label>
      <label class="toggle"><input id="romance" type="checkbox"> <span data-i18n="enableRomance"></span></label>
    </div>
    <p id="settings-error" role="alert" hidden></p>
    <div class="settings-actions">
      <button id="export-play-log" type="button" data-i18n="exportLog"></button>
      <button id="reset-save" type="button" class="danger" data-i18n="resetSave"></button>
    </div>
    <form method="dialog"><button class="primary" data-i18n="close"></button></form>
  </dialog>

  <dialog id="reset-confirm" aria-labelledby="reset-title" aria-describedby="reset-description">
    <h2 id="reset-title" data-i18n="resetTitle"></h2>
    <p id="reset-description" data-i18n="resetDescription"></p>
    <form method="dialog">
      <button autofocus data-i18n="cancel"></button>
      <button id="confirm-reset" type="button" class="danger" data-i18n="deleteSaves"></button>
    </form>
    <p id="reset-error" role="alert" hidden></p>
  </dialog>

  <dialog id="saves" aria-labelledby="saves-title">
    <h2 id="saves-title" data-i18n="saves"></h2>
    <div id="slots"></div>
    <form method="dialog"><button data-i18n="close"></button><button type="button" data-home data-i18n="home"></button></form>
  </dialog>

  <dialog id="about" aria-labelledby="about-title">
    <h2 id="about-title" data-i18n="aboutTitle"></h2>
    <p data-i18n="aboutDescription"></p>
    <p data-i18n="aboutEngine"></p>
    <form method="dialog"><button data-i18n="close"></button></form>
  </dialog>
  <p id="message" class="message" role="alert" hidden></p>
</main>`;

export function drawStaticText() {
  for (const node of document.querySelectorAll<HTMLElement>('[data-i18n]')) {
    node.textContent = t(node.dataset.i18n as StaticKey);
  }
  for (const node of document.querySelectorAll<HTMLElement>('[data-i18n-aria]')) {
    node.setAttribute('aria-label', t(node.dataset.i18nAria as StaticKey));
  }
}
