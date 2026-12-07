# Copybara — App Review notes

Copybara is a native, local clipboard-history utility for macOS 12 or later.
No sign-in, backend, subscription or in-app purchase is required.

In response to guideline 2.4.5, version 0.1.16 (18) removes the Accessibility
API calls used to check and request access. When you select a clip to paste,
Copybara writes it to the macOS pasteboard and uses public Core Graphics APIs
to send Command-V to the previously active app. This requires the macOS
PostEvent permission. Copybara sends the shortcut only in response to your
paste action and does not read the screen or inspect other apps' controls.

## Review steps

1. Launch Copybara. Its icon appears in the menu bar. Complete or dismiss the
   welcome screen if it appears.
2. In TextEdit, copy two different lines of sample text one at a time. Place
   the cursor on a blank line. Press Command-Shift-V to open history, select
   the first line, and press Return.
3. If Copybara opens the permission guide, click **Allow Automatic Pasting…**
   and follow the macOS instructions. You can also grant it in System Settings → Privacy &
   Security. Depending on the macOS version, look under Accessibility, Device
   Control and Data Access, or System & App Protection Override.
4. With permission granted and the cursor in TextEdit, reopen Copybara with
   Command-Shift-V, select the first line, and press Return. The popup closes
   and the first line appears in TextEdit.
5. Pin an entry, add a comment using Option-N, and search for the comment. The
   context menu also offers paste without formatting and deletion.
6. Open Settings to manage history, privacy exclusions and text snippets.

The Mac App Store build enables App Sandbox and contains no Sparkle framework,
GitHub update checker, appcast configuration or in-app update action. Updates
are delivered through the Mac App Store.

History, comments, snippets and settings are stored locally. The app does not
send clipboard contents off the device and includes no analytics, advertising
or crash-reporting SDK. Concealed/transient clipboard markers are respected;
this relies on the copying application marking its data appropriately.

Launch at login requires macOS 13 or later; Liquid Glass requires macOS 26 and
falls back to native material on earlier releases.

No non-sandboxed helper, private API, downloaded executable or external tool is
required by the shipping app. The screenshot export tools in the repository
are developer-only tools and are not part of the app bundle.

The website/support/privacy links are in the locale metadata files. Screenshots
use controlled demonstration entries, never a user's private clipboard.

Apple documents the permission in
[`CGRequestPostEventAccess`](https://developer.apple.com/documentation/coregraphics/cgrequestposteventaccess())
and the distinction from Accessibility API access in the
[Apple DTS forum](https://developer.apple.com/forums/thread/744440).
