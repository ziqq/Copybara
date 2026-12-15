/* Copyright (c) 2026 Anton Ustinoff. Use and redistribution are subject to LICENSE. */
import type {Translation} from './types.ts';
/** English public product copy. */
const en: Translation = {
  label: 'English',
  meta: {
    index: {title: 'Copybara — clipboard history for Mac', description: 'Free clipboard history for Mac. Find copied text, links and images, pin what you need and paste with your keyboard. No cloud sync.'},
    privacy: {title: 'Privacy — Copybara', description: 'How Copybara stores clipboard history locally, sends the paste shortcut, and checks for updates. Privacy information for the app and website.'},
  },
  nav: {label: 'Main navigation', language: 'Language', home: 'Home', privacy: 'Privacy', support: 'Support'},
  hero: {
    eyebrow: 'For macOS', title: 'Your clipboard history, right at hand.',
    lead: 'Find copied text, links and images, pin what you need and paste with your keyboard.',
    download: 'Download for Mac', guide: 'How it works', note: 'Free · macOS 12+ · No cloud sync',
    alt: 'Copybara clipboard history with text, a PDF, a link and an image',
    caption: 'Copybara with Liquid Glass on macOS 26 and later.',
  },
  features: {label: 'Put your clipboard history to work', items: [
    {title: 'Pick up where you left off', text: 'Search for a paragraph or link you copied earlier and paste it into the app you were using. Paste rich text as plain text when you need to.'},
    {title: 'Find more than text', text: 'Go back to images and files you copied. Copybara saves each file’s path, so it needs the original file to be in the same place.'},
    {title: 'Keep a shortlist', text: 'Pin clips you use often and add searchable comments so they’re easy to find again.'},
  ]},
  steps: {title: 'From search to paste', open: 'Open history', find: 'Find a clip', paste: 'Paste', permission: 'For direct pasting, allow Copybara to send keyboard events when macOS asks.'},
  pins: {title: 'Pin what you use often.', text: 'Pin a work address, a project link or a reply you send often. Add a comment so you can find the clip using your own words.', alt: 'Pinned clips in Copybara with searchable comments'},
  gallery: {title: 'Choose how much history to keep.', text: 'Set the number of recent clips to keep and choose when they expire. Pinned clips stay outside both limits.', alt: 'Copybara Settings showing the keyboard shortcut, history, search mode and appearance'},
  data: {eyebrow: 'Local storage', title: 'Your history stays on your Mac.', paragraphs: ['Copybara keeps your history and snippets on your Mac and works without an account or cloud sync.', 'The direct-download build checks for updates through GitHub when you ask it to. Sparkle verifies the updates.'], link: 'Read the privacy policy'},
  faq: {title: 'Frequently asked questions', items: [
    {title: 'Why use Copybara if Spotlight already has clipboard history?', text: 'Spotlight in macOS Tahoe lets you search and paste from your clipboard history. Copybara gives you a place to pin frequently used clips, add searchable comments and choose how long to keep your history. It works on macOS 12 and later.'},
    {title: 'Why does Copybara need permission to send keyboard events?', text: 'When you choose to paste a clip, Copybara returns you to the previous app and sends ⌘V there. macOS requires permission to send that shortcut. Where you grant the permission depends on your macOS version.'},
  ]},
  download: {title: 'Copybara for your Mac', requirements: 'macOS 12 or later', releases: 'All releases on GitHub'},
  support: {title: 'Need a hand?', text: 'Report a problem or suggest an improvement on GitHub. For a private support request, contact the developer by email.', issues: 'Open an issue', email: 'Email Anton', caution: 'Include your macOS and Copybara versions. Remove passwords and other private clipboard contents from logs and screenshots.'},
  policy: {title: 'Privacy policy', source: 'Policy source'}, footer: {developer: '© 2026 Anton Ustinoff. ', privacy: 'Privacy policy'},
};
export default en;
