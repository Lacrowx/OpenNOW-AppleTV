<div align="center">

<img src="logo.png" alt="OpenNOW logo" width="140" />

# OpenNOW for Apple TV

**The tvOS version of [OpenNOW](https://github.com/OpenCloudGaming/OpenNOW), the open-source GeForce NOW client.**<br>
Play your GeForce NOW library on your TV, with a controller, at up to 120 Hz.

[![Latest release](https://img.shields.io/github/v/release/Lacrowx/OpenNOW-AppleTV?style=flat-square&label=release&color=76b900)](https://github.com/Lacrowx/OpenNOW-AppleTV/releases/latest)
[![tvOS build](https://img.shields.io/github/actions/workflow/status/Lacrowx/OpenNOW-AppleTV/tvos-build.yml?branch=tvos&style=flat-square&label=tvOS%20build)](https://github.com/Lacrowx/OpenNOW-AppleTV/actions/workflows/tvos-build.yml)
[![Platform](https://img.shields.io/badge/platform-tvOS%2027.1%2B-black?style=flat-square&logo=apple)](#what-you-need)
[![License](https://img.shields.io/github/license/Lacrowx/OpenNOW-AppleTV?style=flat-square)](LICENSE)

[Install](#install) · [Features](#features) · [120 Hz](#play-at-120-hz) · [Troubleshooting](#troubleshooting) · [Report a problem](https://github.com/Lacrowx/OpenNOW-AppleTV/issues)

</div>

> [!IMPORTANT]
> **This repository is the Apple TV (tvOS) app only.** It is an unofficial fork of OpenNOW that turns its iOS client into a native tvOS app, and it is not maintained by the OpenNOW team.
> For Windows, macOS, Linux, iPhone, iPad or Android, use the [official OpenNOW repository](https://github.com/OpenCloudGaming/OpenNOW).

<table>
  <tr>
    <td><img src="ios/OpenNOWtvOS/Screenshots/home.jpg" alt="Home screen" /></td>
    <td><img src="ios/OpenNOWtvOS/Screenshots/sign-in.jpg" alt="Sign-in with a QR code" /></td>
  </tr>
  <tr>
    <td><img src="ios/OpenNOWtvOS/Screenshots/queue.jpg" alt="Queue screen" /></td>
    <td><img src="ios/OpenNOWtvOS/Screenshots/settings.jpg" alt="Settings" /></td>
  </tr>
</table>

## Features

| | |
|---|---|
| 📺 **Made for the TV** | A console-style home screen for the Siri Remote and game controllers. Sign in by scanning a QR code with your phone. |
| ⚡ **Fast streaming** | Hardware video decoding, and [120 Hz](#play-at-120-hz) at 1080p and 1440p. |
| 🌈 **HDR and surround** | HDR10, and 5.1 or 7.1 surround sound when your TV or receiver supports it. |
| 🎮 **Controllers** | PlayStation, Xbox and other pads, up to four players. DualSense shows PlayStation button prompts and rumbles. |
| 🏠 **Top Shelf** | Your running and recently played games on the Apple TV Home screen. |
| 🔔 **Update notice** | The app tells you when a new version is out. |

The full list, with known limits, is in the [Apple TV app README](ios/OpenNOWtvOS/README.md).

## What you need

- An **Apple TV** on **tvOS 27.1** or later
- A **Mac** with **Xcode** (free in the Mac App Store)
- A free **Apple ID** (a paid developer account works too, but is not needed)
- A **game controller**: the Siri Remote can browse and sign in, but cannot play
- Your own **GeForce NOW account**

There is no App Store or TestFlight version. You install the app on your Apple TV from your Mac, which takes about 20 minutes the first time.

<details>
<summary><strong>Tested setups</strong></summary>

| Apple TV | tvOS | TV | 120 Hz | HDR10 | Surround | Controller |
|---|---|---|---|---|---|---|
| Apple TV 4K (4th generation), Ethernet | 27.2 | TCL C8L | ✅ 1440p and 1080p | ✅ | ✅ 7.1 (measured, not heard on a receiver) | ✅ DualSense |

Other Apple TV models and TVs should work but have not been tried. If yours works or doesn't, please [say so in an issue](https://github.com/Lacrowx/OpenNOW-AppleTV/issues) so it can be added here.

</details>

## Install

### 1. Set up Xcode

1. Install **Xcode** from the Mac App Store and open it once. When it asks which platforms to download, tick **tvOS**.
2. In Xcode, open **Xcode → Settings → Accounts**, press **+**, choose **Apple ID** and sign in.

### 2. Pair your Apple TV with the Mac

The Apple TV and the Mac must be on the same network.

1. On the Apple TV, open **Settings → Remotes and Devices → Remote App and Devices** and leave this screen open.
2. On the Mac, in Xcode, open **Window → Devices and Simulators**. Select your Apple TV on the left, press **Pair**, and type the code shown on the TV.
3. If the Apple TV later asks you to turn on **Developer Mode**, turn it on and let it restart.

### 3. Run the installer

Open the **Terminal** app on your Mac and run these two commands:

```bash
git clone --depth 1 https://github.com/Lacrowx/OpenNOW-AppleTV.git && cd OpenNOW-AppleTV
```

```bash
sh ios/OpenNOWtvOS/BuildScripts/install.sh
```

The installer checks your setup and tells you what to fix if something is missing. It asks which Apple ID and which Apple TV to use, builds the app and opens it on your TV. If Homebrew tools are missing it installs them, or asks you to install [Homebrew](https://brew.sh) first.

That's it: **OpenNOW** is now on your Apple TV's Home screen.

### Keep it running

- **Free Apple ID:** Apple lets apps you install yourself run for **7 days**. After that the app no longer opens. Run the installer again to reinstall it; your sign-in and settings stay.
- **Update to a new version:**

  ```bash
  cd OpenNOW-AppleTV && git pull && sh ios/OpenNOWtvOS/BuildScripts/install.sh
  ```

<details>
<summary><strong>Other ways to install</strong></summary>

- **By hand in Xcode:** the step-by-step version is in the [Apple TV app README](ios/OpenNOWtvOS/README.md#install-on-your-apple-tv).
- **Unsigned IPA:** each [release](https://github.com/Lacrowx/OpenNOW-AppleTV/releases) has an unsigned `.ipa` for sideloading tools that sign it with your own Apple ID. It has not been tried with any sideloading tool yet, so the installer above is the tested way.

</details>

## Troubleshooting

| What you see | What to do |
|---|---|
| "No Apple TV is paired with this Mac" | Do step 2 again. Keep the Apple TV awake and on the same network as the Mac. |
| "Xcode has no Apple account yet" | Sign in under **Xcode → Settings → Accounts**, then run the installer again. |
| The build fails with a signing or provisioning error | Check you are signed in under **Xcode → Settings → Accounts**. With a free Apple ID you can have at most 3 apps installed this way at a time; remove another one if needed. |
| You picked the wrong Apple ID or Apple TV | Delete `ios/OpenNOWtvOS/Signing.local.xcconfig` (Apple ID) or `ios/OpenNOWtvOS/BuildScripts/deploy.local` (Apple TV) and run the installer again. |
| Anything else | The full build log is `Build/tvos-device-build.log`. [Open an issue](https://github.com/Lacrowx/OpenNOW-AppleTV/issues) and attach it. |

## Play at 120 Hz

The Apple TV sends 120 Hz to the TV only below 4K: at **1440p** or **1080p**. OpenNOW switches the TV to that mode for you.

You need:

- A **GeForce NOW Ultimate** membership. Other tiers stream at up to 60 fps.
- A TV that accepts **120 Hz over HDMI**. On many TVs only some HDMI ports do (often labelled 4K@120 or HDMI 2.1), and some need an enhanced HDMI signal setting turned on for that port in the TV's menu.

Then, in OpenNOW:

1. Open **Settings → Stream**.
2. Set **Resolution** to **2560 x 1440** (or **1920 x 1080**).
3. Set **Frame Rate** to **120 fps**.
4. Under **Video**, set **Display Mode** to either:
   - **Automatic**: the TV switches to 120 Hz when a 120 fps stream starts and keeps its own mode in the menus, or
   - a mode ending in **120 Hz** (for example 2560 × 1440 · 120 Hz): the TV stays at 120 Hz for the whole app, menus included. If the TV shows a black screen, wait 15 seconds and the old mode comes back.

Start a game. The TV's own info screen should now show 120 Hz. HDR works at 120 Hz too.

> [!TIP]
> - **4K at 120 fps does not work.** The Apple TV has no 4K 120 Hz mode, so the TV stays at 60 Hz, and in testing a 4K 120 fps stream also decoded too slowly and skipped frames. Use 1440p.
> - **When You Leave the App** (next to Display Mode) decides whether the TV goes back to its own mode at once, after a short break (the default), or stays at the app's mode.
> - Use a wired network if you can. 120 fps sends twice as many frames, so Wi-Fi hiccups show up more.

## Problems and ideas

Report problems with the Apple TV app [in this repository's issues](https://github.com/Lacrowx/OpenNOW-AppleTV/issues), not to the official OpenNOW project. Please include your Apple TV model, tvOS version and controller.

## About this repository

| Folder | What it is |
|---|---|
| [`ios/OpenNOWtvOS/`](ios/OpenNOWtvOS) | The Apple TV app: tvOS shell, Top Shelf, build and install scripts |
| [`ios/OpenNOWiOS/`](ios/OpenNOWiOS) | The official iOS client, whose shared sources the Apple TV app builds for tvOS |
| `opennow-stable/`, `native/`, `locales/`, … | The official OpenNOW desktop app, kept only so the Apple TV work can be sent back upstream. Not built, tested or supported here. |

The goal is to get the Apple TV app into official OpenNOW.

## Legal

OpenNOW is an independent community project and is not affiliated with, endorsed by, or sponsored by NVIDIA or Apple. NVIDIA and GeForce NOW are trademarks of NVIDIA Corporation; Apple TV and tvOS are trademarks of Apple Inc. You must use your own GeForce NOW account.

Licensed under the [MIT License](LICENSE). Thanks to the [OpenNOW](https://github.com/OpenCloudGaming/OpenNOW) team and contributors for the client this port is built on.
