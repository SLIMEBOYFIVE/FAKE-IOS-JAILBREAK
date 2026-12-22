# FAKE-IOS-JAILBREAK

> **This is a completely FAKE jailbreak.**  
> It does **not** exploit anything, does **not** jailbreak your device, and does **not** install any packages.

This project is a realistic-looking **simulator** of a modern semi-untethered jailbreak UI (inspired by tools like Dopamine / Taurine / unc0ver style interfaces).  
It is intended for:

- Educational purposes (showing how easy it is to fake a jailbreak UI)
- Concept / mockup work
- Trolling / demos
- Learning SwiftUI animations and progress UIs

**Do not** distribute this as a real jailbreak. Anyone who claims otherwise is lying.

---

## Features (all simulated)

- Device model + iOS version detection (uses real `UIDevice` info)
- Multi-stage progress with realistic-looking logs
- Animated progress bar + spinning indicators
- Fake kernel exploit / AMFI / bootstrap stages
- "Success" screen with fake package manager install buttons
- Dark, modern UI

---

## How to build

1. Open `FakeJailbreak.xcodeproj` in Xcode (or create a new iOS App project and copy the Swift files).
2. Set your Team / Bundle ID.
3. Build & run on a real device or simulator.

> Note: The project structure is provided as source files. You may need to create a new Xcode project and add the files if the `.xcodeproj` is incomplete in this repo.

---

## Disclaimer

This software performs **zero** privilege escalation.  
It cannot and will not jailbreak any iOS device.  
Use at your own risk for demonstration only.

Made for fun and awareness.
