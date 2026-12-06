type WebApp = {
  ready(): void;
  expand(): void;
  initDataUnsafe?: { user?: { language_code?: string } };
  themeParams?: { bg_color?: string };
  onEvent?(name: 'themeChanged', callback: () => void): void;
  BackButton?: {
    show(): void;
    hide(): void;
    onClick(callback: () => void): void;
  };
};

declare global {
  interface Window {
    Telegram?: { WebApp?: WebApp };
    TelegramWebviewProxy?: object;
  }
}

const sdk = 'https://telegram.org/js/telegram-web-app.js';

export function loadTelegram(canGoBack: () => boolean, goBack: () => void, onLanguage: (language: string) => void) {
  const launch = new URLSearchParams(window.location.hash.slice(1));
  if (!window.TelegramWebviewProxy && !launch.has('tgWebAppData')) return () => {};

  let app: WebApp | undefined;
  const syncBackButton = () => {
    const button = app?.BackButton;
    if (canGoBack()) button?.show();
    else button?.hide();
  };
  const syncTheme = () => {
    const color = app?.themeParams?.bg_color ?? '';
    const style = document.documentElement.style;
    if (/^#[0-9a-f]{6}$/i.test(color)) style.setProperty('--telegram-frame', color);
    else style.removeProperty('--telegram-frame');
  };
  function connect() {
    app = window.Telegram?.WebApp;
    if (!app) return;
    app.BackButton?.onClick(goBack);
    app.onEvent?.('themeChanged', syncTheme);
    syncTheme();
    syncBackButton();
    const language = app.initDataUnsafe?.user?.language_code;
    if (typeof language === 'string') onLanguage(language);
    app.ready();
    app.expand();
  }

  if (window.Telegram?.WebApp) {
    connect();
  } else {
    const script = document.createElement('script');
    script.src = sdk;
    script.async = true;
    script.addEventListener('load', connect, { once: true });
    document.head.append(script);
  }
  return syncBackButton;
}
