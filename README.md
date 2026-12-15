# OrangeFox Recovery for Sony Xperia 1 V

English · [简体中文](README.zh.md)

Unofficial recovery for the Sony Xperia 1 V (`pdx234`, XQ-DQ72).

[Download releases](https://github.com/bincat233/orangefox-pdx234/releases) · [View builds](https://github.com/bincat233/orangefox-pdx234/actions/workflows/orangefox.yml)

<p align="center">
  <a href="https://sony.scene7.com/is/image/sonyglobalsolutions/00_02_Large_static_D?$largeImage$&fmt=png-alpha"><img src="assets/xperia-1-v.png" width="520" alt="Sony Xperia 1 V"></a>
</p>

## Changes from upstream

This build updates the [original Xperia 1 V port by sony-sm8550-TWRP](https://github.com/sony-sm8550-TWRP/device_sony_pdx234-TWRP/tree/fox_12.1) with newer OrangeFox code from the `fox_12.1` branch. The December 15, 2026 release ZIP is labeled `R12.0_1`.

- **Vibration** — Restored touch feedback by initializing the CS40L25 controller at startup and sending vibration requests directly to its driver.
- **Back gestures** — Fixed swipes that failed to trigger Back on either edge. The gesture zones are twice as wide, and a shorter swipe now triggers the action.

## What works

| Status | Features |
| --- | --- |
| Working upstream | ADB, decryption, display, fastbootd, flashing, MTP, ADB sideload, USB OTG |
| Fixed in this build | Vibration and edge swipe gestures for Back |
| Known issues | None currently documented |

Upstream listed vibration as its only known failure. The upstream feature list has not been fully retested on this build.

## Build with GitHub Actions

Open [OrangeFox Recovery Build](https://github.com/bincat233/orangefox-pdx234/actions/workflows/orangefox.yml), select **Run workflow**, and choose the `main` branch.

The workflow fetches the device trees from [sony-sm8550-TWRP](https://github.com/sony-sm8550-TWRP) and builds the `twrp_pdx234-eng` target. It needs `contents: write` permission to publish the OrangeFox ZIP and its MD5 checksum to GitHub Releases.

## Prepare the source locally

Follow the [workflow’s sync steps](.github/workflows/orangefox.yml) to create a fresh OrangeFox 12.1 source tree, including the theme. From this repository’s root, run the following command, adjusting the path if needed.

```bash
./scripts/prepare.sh "$HOME/build/fox_12.1"
```

The script patches `bootable/recovery` and creates `pdx234` and `sm8550-common` under `device/sony/`. It stops if either directory already exists.
