# Sony Xperia 1 V 版 OrangeFox Recovery

[English](README.md) · 简体中文

适用于 Sony Xperia 1 V（`pdx234`，XQ-DQ72）的非官方 Recovery。

[下载发布包](https://github.com/bincat233/orangefox-pdx234/releases) · [查看构建记录](https://github.com/bincat233/orangefox-pdx234/actions/workflows/orangefox.yml)

<p align="center">
  <a href="https://sony.scene7.com/is/image/sonyglobalsolutions/00_02_Large_static_D?$largeImage$&fmt=png-alpha"><img src="assets/xperia-1-v.png" width="520" alt="索尼 Xperia 1 V"></a>
</p>

## 相比上游的改进

本项目基于 [sony-sm8550-TWRP 的 Xperia 1 V 适配](https://github.com/sony-sm8550-TWRP/device_sony_pdx234-TWRP/tree/fox_12.1)，将 OrangeFox 更新到 `fox_12.1` 分支的较新版本。2026 年 12 月 15 日发布的 ZIP 文件名标注为 `R12.0_1`。

- **振动** — 修复点击时没有振动反馈的问题。Recovery 启动时会初始化 CS40L25，随后直接通过驱动控制振动。
- **返回手势** — 修复从屏幕左右边缘滑动无法触发返回的问题。两侧触发区域加宽一倍，滑动更短的距离即可返回。

## 功能状态

| 状态 | 功能 |
| --- | --- |
| 上游确认可用 | ADB、数据解密、屏幕显示、fastbootd、刷写、MTP、ADB Sideload、USB OTG |
| 本版已修复 | 振动反馈、左右边缘滑动返回 |
| 已知不可用 | 暂无记录 |

上游唯一列为不可用的功能是振动。上游列出的可用功能尚未在本版逐项复测。

## 使用 GitHub Actions 构建

打开 [OrangeFox Recovery Build](https://github.com/bincat233/orangefox-pdx234/actions/workflows/orangefox.yml)，点击 **Run workflow**，选择 `main` 分支运行。

工作流从 [sony-sm8550-TWRP](https://github.com/sony-sm8550-TWRP) 获取设备树，构建 `twrp_pdx234-eng` 目标。将 OrangeFox ZIP 和 MD5 校验文件发布到 GitHub Releases 需要 `contents: write` 权限。

## 在本地准备源码

按照[工作流中的同步步骤](.github/workflows/orangefox.yml)准备一份包含主题的全新 OrangeFox 12.1 源码。在本仓库根目录运行以下命令，按需替换源码路径。

```bash
./scripts/prepare.sh "$HOME/build/fox_12.1"
```

脚本会修改 `bootable/recovery`，并在 `device/sony/` 下创建 `pdx234` 和 `sm8550-common`。如果任一目录已存在，脚本会停止。
