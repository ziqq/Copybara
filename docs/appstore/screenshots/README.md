# App Store screenshots

The six screenshots show the production Mac App Store popup and settings
window with demo clips and a short heading per scene in English and Russian.

| Language | Clipboard history | Pinned clips | Settings |
| --- | --- | --- | --- |
| English | [History](en/01-history.png) | [Pinned clip](en/02-pins.png) | [Settings](en/03-settings.png) |
| Русский | [История](ru/01-history.png) | [Закреплённая запись](ru/02-pins.png) | [Настройки](ru/03-settings.png) |

- `en/` and `ru/`: upload PNGs, 2880 × 1800 pixels, opaque RGB. The screenshot
  fixture places the backdrop beneath the native Liquid Glass popup before
  capture. The export places the native Settings window over the same backdrop.
- `web/en/` and `web/ru/`: separate landing page images. The WebP crops keep
  the captured Liquid Glass backgrounds and the native Settings window.
- `contact-sheet.png`: review only, English above Russian.
- `manifest.json`: upload file order, language and dimensions.

The history scene shows seven recent clips of several types. The pinned scene
shows six pinned clips with comments. The settings scene uses the application's
own active settings window with its original proportions.

Apple's current [screenshot specifications](https://developer.apple.com/help/app-store-connect/reference/app-information/screenshot-specifications)
allow this Mac screenshot size and require images without transparency. All six
upload files were checked for exact dimensions and opaque RGB export.

## Re-export

From the repository root on a Mac with macOS 26 or later, Xcode, XcodeGen and
screen capture access:

```sh
python3 scripts/export_appstore_screenshots.py --build
```

The script builds `project.appstore.yml` from a temporary source copy with the
screenshot renderer and a dedicated bundle ID. Each fixture exits after its
native window is captured. The raw PNGs, isolated home and build products remain
under `build/appstore-screenshots`.

To regenerate the upload PNGs and contact sheet from the captured windows,
use the backdrop bundled with the screenshot fixture:

```sh
xcrun swift -module-cache-path build/appstore-screenshots/ModuleCache \
  docs/appstore/screenshots/fixtures/Derivatives.swift \
  "$PWD/build/appstore-screenshots/captures" \
  "$PWD/docs/appstore/screenshots" \
  "$PWD/build/appstore-screenshots/StoreDerivedData/Build/Products/Debug/Copybara Debug.app/Contents/Resources/StoreBackdrop.png"
```
