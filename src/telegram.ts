declare global {
  interface Window {
    Telegram?: { WebApp?: object };
  }
}

export function loadTelegram() {
  if (!window.Telegram?.WebApp) return;
  const script = document.createElement('script');
  script.src = 'https://telegram.org/js/telegram-web-app.js';
  script.async = true;
  document.head.append(script);
}
