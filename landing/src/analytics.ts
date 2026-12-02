/* Copyright (c) 2026 Anton Ustinoff. Use and redistribution are subject to LICENSE. */

import {siteURL} from './data.ts';

const counterID = 114824848;

/** Records visits and download clicks on the public landing site. */
export function initializeAnalytics() {
  if (location.origin !== siteURL) return;

  const pending: unknown[][] = [];
  const enqueue = Object.assign((...args: unknown[]) => { pending.push(args); }, {
    a: pending,
    l: Date.now(),
  });
  const metrika = window as Window & {ym?: (...args: unknown[]) => void};
  metrika.ym = enqueue;
  enqueue(counterID, 'init', {
    clickmap: false,
    disableYtm: true,
    ecommerce: false,
    trackLinks: false,
    webvisor: false,
  });

  const script = document.createElement('script');
  script.async = true;
  script.src = `https://mc.yandex.ru/metrika/tag.js?id=${counterID}`;
  document.head.append(script);

  for (const link of document.querySelectorAll('[data-download]')) {
    link.addEventListener('click', () => {
      metrika.ym?.(counterID, 'reachGoal', 'download_click');
    });
  }
}
