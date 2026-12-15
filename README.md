# OrangeFox R12.1 for Sony Xperia 1 V

English · [简体中文](README.zh.md)

Unofficial OrangeFox Recovery for the Sony Xperia 1 V (`pdx234`, XQ-DQ72). This build supports CS40L25 haptic feedback and widens the back gesture zones on both screen edges.

[Download releases](https://github.com/bincat233/orangefox-pdx234/releases) · [View builds](https://github.com/bincat233/orangefox-pdx234/actions/workflows/orangefox.yml)

## Build with GitHub Actions

Open [OrangeFox Recovery Build](https://github.com/bincat233/orangefox-pdx234/actions/workflows/orangefox.yml), select **Run workflow**, and choose the `main` branch.

The workflow fetches the device trees from [sony-sm8550-TWRP](https://github.com/sony-sm8550-TWRP) and builds the `twrp_pdx234-eng` target. It needs `contents: write` permission to publish the OrangeFox ZIP and its MD5 checksum to GitHub Releases.

## Prepare the source locally

Follow the [workflow’s sync steps](.github/workflows/orangefox.yml) to create a fresh OrangeFox 12.1 source tree, including the theme. From this repository’s root, run the following command, adjusting the path if needed.

```bash
./scripts/prepare.sh "$HOME/build/fox_12.1"
```

The script patches `bootable/recovery` and creates `pdx234` and `sm8550-common` under `device/sony/`. It stops if either directory already exists.
