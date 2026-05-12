# Bagua Keyboard

Bagua Keyboard is an iOS custom keyboard for entering I Ching hexagram symbols from paired Bagua trigrams.

The keyboard shows the eight trigrams. Tap once to choose the upper trigram, then tap again to choose the lower trigram. The extension inserts the matching Unicode hexagram symbol using the King Wen sequence.

For example:

- `☰` then `☷` inserts `䷋` / 否
- `☷` then `☷` inserts `䷁` / 坤
- `☰` then `☰` inserts `䷀` / 乾

The installed app is only there to help iOS register the keyboard. After setup, you use Bagua from the keyboard switcher in any app with a text field.

## Features

- Custom iOS keyboard extension
- Eight trigram buttons: 乾, 兑, 离, 震, 巽, 坎, 艮, 坤
- Two-tap hexagram composition: upper trigram first, lower trigram second
- King Wen hexagram lookup table
- Unicode hexagram insertion
- `清` clears the pending upper trigram
- `⌫` clears a pending trigram first, then deletes text
- `🌐` switches to the next iOS input mode
- Full Access is not requested or required

## What You Need

- macOS
- Xcode
- An iPhone or iPad
- A USB cable for the first install
- A free Apple ID

This project is set up for personal installation with Xcode and a free Apple ID because I am not distributing it through the App Store right now or paying Apple's yearly developer membership fee.

The free route has a few limits:

- The app is for your own devices, not public distribution.
- The signing profile expires after about 7 days.
- After it expires, open the project in Xcode and run it again to re-sign/reinstall it.
- If you want to share the app broadly, use TestFlight, Ad-Hoc distribution, or the App Store, Apple requires the paid developer program.

## Install On Your iPhone Or iPad

1. Open the project in Xcode:

   ```sh
   open BaguaKeyboard.xcodeproj
   ```

2. Sign in with your Apple ID:

   ```text
   Xcode > Settings > Accounts
   ```

   Click `+`, choose `Apple ID`, and sign in.

3. Select the project in Xcode, then select the `BaguaKeyboard` app target.

4. Open `Signing & Capabilities`.

5. Set `Team` to your personal Apple ID team.

6. If Xcode says the bundle identifier is unavailable, change it to something unique, for example:

   ```text
   com.yourname.BaguaKeyboard
   ```

7. Select the `BaguaKeyboardExtension` target and make sure it also uses your personal Apple ID team.

8. Connect your iPhone or iPad with USB.

9. In Xcode's device menu, choose your iPhone or iPad.

10. Press `Run`.

Xcode will build, sign, install, and launch the host app on your device.

## Trust The App

The first time you install a free-signed app, iOS may block it until you trust your Apple ID's developer profile.

On the iPhone or iPad, go to:

```text
Settings > General > VPN & Device Management
```

Open the developer profile for your Apple ID and tap `Trust`.

## Enable The Keyboard

After the host app is installed, enable the keyboard on the device:

```text
Settings > General > Keyboard > Keyboards > Add New Keyboard > Bagua
```

Full Access is not required.

Then open any app with a text field, switch keyboards with the globe key, and choose `Bagua`.

## Re-Signing After 7 Days

Free provisioning profiles expire after about a week. When the app stops launching, reconnect the device, open the project in Xcode, select your device, and press `Run` again.

To make this less annoying, enable wireless debugging:

1. Connect the device with USB.
2. In Xcode, open:

   ```text
   Window > Devices and Simulators
   ```

3. Select your iPhone or iPad.
4. Enable `Connect via network`.

After that, Xcode can usually rebuild and re-sign over Wi-Fi as long as the Mac and device are on the same network.

## Why This Is Not On The App Store

Apple's paid Developer Program is required for wider distribution options like:

- App Store release
- TestFlight
- Ad-Hoc installs for other people's devices
- Longer-lived distribution signing
- Push notifications or other paid-program capabilities

For now, Bagua Keyboard is intended as a personal/local install. That means the setup is a little more manual, but it avoids the yearly membership cost.

## Privacy

The keyboard extension sets `RequestsOpenAccess` to `false`, so iOS does not grant it Full Access. The keyboard does not need network access to compose or insert hexagrams.
