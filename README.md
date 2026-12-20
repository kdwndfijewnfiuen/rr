# PuniYWP r16Menu

Target Bundle ID: `com.Level5.YWP`

## Build on GitHub

1. Create a GitHub repository and upload the contents of this folder.
2. Open the **Actions** tab.
3. Run **Build PuniYWP** (or push to `main`).
4. Download the `PuniYWP-deb` artifact from the completed workflow.

## Important status

This is a first-pass native r16Menu port based on the supplied HTML and the supplied
r16Menu Theos template. The fixed patch entries are transferred into `addPatch`.

The HTML's speed, delay, and damage controls calculate new machine-code bytes when
their values change. The supplied r16Menu header exposes slider creation and value
reading, but does not expose a slider-change callback. Therefore the three sliders
are currently value controls only and do **not** apply regenerated patches. The
same-color selector from the HTML is represented by its initial selection only.

The offsets are copied from the supplied HTML and have not been verified against
the installed game's current executable/version. A successful CI compile would not
prove that the patches are safe or compatible at runtime.

## Changing the target app

Edit `PuniYWP.plist` and replace `com.Level5.YWP` in the `Bundles` array.
