# AM Tactical 2X — Garmin Connect IQ watch-face starter

Target: Garmin Instinct 2X Solar (standard edition).

This is a Monkey C source project, **not a compiled `.PRG`**. It must be built with Garmin's Connect IQ SDK and signed with a developer key before sideloading.

## Intended layout
- Large central digital time
- Small upper-right circular heart-rate display
- Steps and battery
- VO2 Max at the bottom instead of the date

## Device/API notes
Garmin watch faces have a restricted API surface to protect battery life. In particular, a watch face cannot directly read GPS or compass sensors. This starter therefore does not pretend to provide live compass/GPS data. VO2 Max is read from the user's Garmin fitness profile when the device/API exposes it; otherwise the field displays `--`.

The Instinct 2 family supports Connect IQ System 5. The source uses a conservative watch-face structure, but it has not been compiled or tested in the Garmin simulator in this environment.

## Build
1. Install Garmin Connect IQ SDK Manager on a supported computer.
2. Install the SDK and the Instinct 2X device definition.
3. Open this folder in VS Code with Garmin's Monkey C extension.
4. Generate a developer key.
5. Use **Monkey C: Build for Device** and select Instinct 2X.
6. Test in the simulator before sideloading.

Official docs:
- https://developer.garmin.com/connect-iq/sdk/
- https://developer.garmin.com/connect-iq/connect-iq-basics/your-first-app/
