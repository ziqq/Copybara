/* Copyright (c) 2026 Anton Ustinoff. Use and redistribution are subject to LICENSE. */
import type {Translation} from './types.ts';
/** English public product copy. */
const en: Translation = {
  label: 'English',
  meta: {
    index: {title: 'Copybara — clipboard history for Mac', description: 'A native clipboard manager for macOS. Search text, images and links, pin useful clips and paste with your keyboard. Your history stays on your Mac.'},
    privacy: {title: 'Privacy — Copybara', description: 'How Copybara stores clipboard history locally, sends the paste shortcut, and checks for updates. Privacy information for the app and website.'},
  },
  nav: {label: 'Main navigation', language: 'Language', home: 'Home', privacy: 'Privacy', support: 'Support'},
  hero: {
    eyebrow: 'For macOS', title: 'Copy now. Paste later.',
    lead: 'Find text, images and files in your clipboard history. Press Return to paste a clip into the app you were using.',
    body: 'Copybara remembers text, images, formatted text and files. Open your history, search, and press Return to paste into the app you were using.',
    download: 'Download for Mac', guide: 'How it works', note: 'Free · macOS 12+ · DMG via GitHub',
    alt: 'Copybara clipboard history with text, a PDF, a link and an image',
    caption: 'Copybara with Liquid Glass on macOS 26 and later.',
  },
  features: {label: 'What Copybara can do', items: [
    {title: 'Fast search', text: 'Open history with ⌘⇧V. Search with fuzzy, exact or regular-expression matching, move with the arrow keys and paste with Return.'},
    {title: 'More than text', text: 'Keep text, images, rich text and file references. Pin useful entries, add searchable comments and paste without formatting when you need to.'},
    {title: 'Only on your Mac', text: 'History is stored on your Mac. No account, cloud sync, advertising or analytics. Recognized password and transient clipboard types are filtered out.'},
  ]},
  steps: {title: 'From copy to paste in three steps', open: 'Open', find: 'Find a clip', paste: 'Paste', permission: 'When prompted, allow Copybara to send keyboard events for direct pasting.', items: [
    {title: 'Copy as usual', text: 'Copybara sits in the menu bar and keeps eligible clipboard entries in a local history.'},
    {title: 'Press ⌘⇧V', text: 'Find an older clip with search or the arrow keys. Keep frequent clips pinned so they are easy to reach.'},
    {title: 'Press Return', text: 'Copybara brings you back to the previous app and pastes the selected clip. When prompted, allow Copybara to send keyboard events for direct pasting.'},
  ]},
  pins: {title: 'Pin what you reuse.', text: 'Keep reply templates, files and other frequently used clips close. Add a comment so you can find a clip in your own words.', alt: 'Pinned clips in Copybara with searchable comments'},
  gallery: {title: 'Make Copybara yours.', text: 'Set a keyboard shortcut, choose how long to keep your history and decide where the window opens.', alt: 'Copybara Settings showing the keyboard shortcut, history, search mode and appearance'},
  data: {eyebrow: 'Local by design', title: 'Your clipboard is not a cloud service.', paragraphs: ['Your history and snippets stay in local application storage. Copybara does not upload clipboard contents, use analytics or require a sign-in.', 'Copybara uses macOS permission to send the paste shortcut when you choose a clip to paste. The direct-download build checks for updates through GitHub when you ask it to; updates are verified by Sparkle.'], link: 'Read the privacy policy'},
  download: {title: 'Copybara for your Mac', requirements: 'macOS 12 or later', releases: 'All releases on GitHub'},
  support: {title: 'Need a hand?', text: 'Report a problem or suggest an improvement on GitHub. For a private support request, contact the developer by email.', issues: 'Open an issue', email: 'Email Anton', caution: 'Include your macOS and Copybara versions. Remove passwords and other private clipboard contents from logs and screenshots.'},
  policy: {title: 'Privacy policy', source: 'Policy source'}, footer: {developer: '© 2026 Anton Ustinoff. ', privacy: 'Privacy policy'},
};
export default en;
