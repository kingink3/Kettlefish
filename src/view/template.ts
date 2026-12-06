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
      <div class="career">
        <strong id="role"></strong>
        <span id="chapter"></span>
      </div>
      <div id="wellbeing" class="wellbeing"></div>
      <div class="scene-menu">
        <button data-dialog="saves">Saves</button>
        <button data-dialog="settings">Settings</button>
      </div>
    </header>

    <div class="scenery" id="scenery">
      <div id="background" class="image-layer"></div>
      <div class="cast" id="cast"></div>
    </div>

    <div class="dialogue">
      <div id="speaker" class="speaker" hidden></div>
      <button id="dialogue-advance" class="dialogue-advance" type="button" aria-label="Advance dialogue">
        <span id="dialogue-text" aria-hidden="true"></span>
        <span id="advance-hint" class="advance-hint" aria-hidden="true">↓</span>
      </button>
      <p id="dialogue-accessible" class="sr-only" aria-live="polite"></p>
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

  <dialog id="settings" aria-labelledby="settings-title">
    <h2 id="settings-title">Settings</h2>
    <label class="toggle"><input id="romance" type="checkbox"> Enable optional romance</label>
    <form method="dialog"><button>Close</button></form>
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
