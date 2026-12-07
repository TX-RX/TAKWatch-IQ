# TAKWatch

<img src="https://raw.githubusercontent.com/TDF-PL/TAKWatch-IQ/main/images/screenshot-2.jpeg" width="200" height="200">

> **Maintained fork.** TAKWatch was created by [TDF-PL](https://github.com/TDF-PL/TAKWatch-IQ), whose listing and releases are no longer available.
> This fork, [TX-RX/TAKWatch-IQ](https://github.com/TX-RX/TAKWatch-IQ), continues its maintenance under the same GPL-3.0 license.
> The ATAK plugin it needs is maintained at [TX-RX/TAKWatch](https://github.com/TX-RX/TAKWatch).

## Description
TAKWatch is an ATAK plugin that communicates with Garmin devices running TAKWatch-IQ (https://github.com/TX-RX/TAKWatch-IQ) application.

## Features
- Sending heart rate to ATAK
- Receiving waypoints from ATAK (persisted on the watch)
- Receiving markers from ATAK (not persisted on the watch)
- Triggering Emergency alert from watch (when SELECT button pressed 5 times rapidly)
- Creating vectors to markers
- Sending routes from ATAK to watch
- Sending chat messages
- Triggering ATAK wipe from watch (when BACK button pressed 5 times rapidly)

## Equipment supported
Only watches with on-device maps (Connect IQ `MapTrackView`) can run the app.

- fēnix® 5 Plus / 5S Plus / 5X Plus / 5X, tactix® Charlie
- fēnix® 6 Pro / 6S Pro / 6X Pro and Sapphire/Solar variants, quatix® 6, tactix® Delta
- fēnix® 7 / 7S / 7X and Pro variants, tactix® 7, quatix® 7, Enduro™ 2
- fēnix® 8 / 8 Solar / 8 Pro, tactix® 8 (including Solar 51mm), quatix® 8, fēnix® E
- fēnix® 9 / 9 Pro / 9 Pro Solar
- epix™ (Gen 2) and epix™ Pro (Gen 2), tactix® 7 AMOLED
- Enduro™ 3 and 4
- Forerunner® 945 / 945 LTE / 955 / 965 / 970
- MARQ® (Gen 1, Gen 2 and Gen 3)

Not supported: Instinct® (all models), fēnix® 6 and 6S without maps, because they cannot display a map.

## Troubleshooting
- "ATAK connection FAILED": check that the watch is connected in Garmin Connect and that ATAK is running with the TAKWatch plugin loaded. A VPN on the phone has been reported to block the connection; try disabling it or excluding Garmin Connect from it.

## Building
Install the Connect IQ SDK (tested with 9.3.0) and download the devices you want, then:

```
monkeyc -f monkey.jungle -d fenix7 -y developer_key.der -o TAKWatch.prg
```

Add `--unit-test` to build the tests in `source/TAKTests.mc`, and run them in the simulator with `monkeydo TAKWatch.prg fenix7 -t`.

## Screenshots

<img src="https://raw.githubusercontent.com/TDF-PL/TAKWatch-IQ/main/images/screenshot-1.png" width="200" height="200">
<img src="https://raw.githubusercontent.com/TDF-PL/TAKWatch-IQ/main/images/screenshot-3.jpeg" width="200" height="200">

## Releases

