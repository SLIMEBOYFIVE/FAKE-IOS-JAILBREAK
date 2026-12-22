# FAKE-IOS-JAILBREAK

> **This is a completely FAKE jailbreak.**  
> It does **not** exploit anything, does **not** jailbreak your device, and does **not** install any packages.

Realistic-looking **SwiftUI simulator** of a modern semi-untethered jailbreak UI.  
For education, demos, concepts, and trolling only.

---

## Build via GitHub Actions (no Mac needed)

1. Go to the **Actions** tab of this repo  
   → https://github.com/SLIMEBOYFIVE/FAKE-IOS-JAILBREAK/actions
2. Select **Build Unsigned IPA**
3. Click **Run workflow** → **Run workflow**
4. Wait ~5–15 minutes
5. Download the artifact **FakeJailbreak-unsigned** (contains `FakeJailbreak.ipa`)

The IPA is **unsigned**. Sideload it with:

- [Sideloadly](https://sideloadly.io/) (Windows / macOS)
- [AltStore](https://altstore.io/) / SideStore
- TrollStore (if your device supports it)

---

## Build locally (with a Mac)

```bash
open FakeJailbreak.xcodeproj
```

In Xcode:
1. Select your Team (free Apple ID works for your own devices)
2. Change Bundle ID if needed
3. Build & Run on a device or simulator

---

## Features (all simulated)

- Real device model + iOS version detection
- Multi-stage progress + fake console logs
- Animated progress ring
- Fake kernel / AMFI / bootstrap stages
- Success screen with fake package-manager buttons
- Dark modern UI

---

## Disclaimer

This software performs **zero** privilege escalation.  
It cannot and will not jailbreak any iOS device.  
Use only for demonstration / educational purposes.
