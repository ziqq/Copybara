# Copybara privacy policy

Last updated: 4 December 2026.
This policy covers Copybara for macOS and this website. Developer: Anton Ustinoff. Contact: [a.a.ustinoff@gmail.com](mailto:a.a.ustinoff@gmail.com).

## Clipboard history stays on your Mac

Copybara reads eligible clipboard entries while recording is enabled and stores text, images, rich text and file references locally. History may include the source app identifier, timestamps, copy counts, pinned state and comments. Snippets and preferences are also stored locally. The developer does not receive this content.
Copybara does not require an account and has no cloud synchronization, advertising, analytics SDK or remote crash reporting. It filters recognized concealed, transient and generated clipboard types. This depends on the copying app marking its content correctly; unmarked sensitive content can still enter history. You can pause recording, exclude apps and delete history.

## Keyboard events for direct paste

When you select a clip to paste, Copybara writes it to the clipboard and sends the paste shortcut to the application you were using. This uses the macOS permission to send keyboard events (PostEvent). Copybara does not use Accessibility APIs or read the screen. You can revoke the permission in System Settings under Privacy & Security. If you revoke it, you can still copy clips and paste them yourself.

## Updates and external services

The direct-download build checks for updates on your request through GitHub and uses Sparkle to verify and install them. GitHub receives the network information needed to serve a request, such as your IP address. Clipboard history is not included. Mac App Store builds use Apple's update service and do not contain Sparkle. Those services have their own privacy policies.

## Deletion and support

Use the app's history controls to delete stored clips. Snippets are managed separately in Settings. Removing the app alone may leave its local data on the Mac. If you contact support, the developer receives the information you choose to send; remove private clipboard content from attachments. GitHub issues are public.

## This website

This website is hosted by GitHub Pages. GitHub processes technical request information to operate its hosting service; see [GitHub's privacy statement](https://docs.github.com/en/site-policy/privacy-policies/github-general-privacy-statement).

The website uses Yandex Metrica to measure visits and clicks on its download buttons. Yandex may process page URLs, referrers, IP addresses and browser information and use cookies or browser storage for analytics. See [Yandex’s privacy policy](https://yandex.ru/legal/confidential/) and the [Metrica opt-out instructions](https://yandex.ru/support/metrica/en/general/opt-out). Fonts and product images are served with the site.

The language selector saves only your chosen language in this website's local storage. It does not access the app or its clipboard history. You can clear this preference in your browser's site-data settings. Download, email and support links lead to external services.

## Changes and contact

This page will be updated when data handling changes. For privacy questions or requests concerning information you sent directly to the developer, email [a.a.ustinoff@gmail.com](mailto:a.a.ustinoff@gmail.com).
