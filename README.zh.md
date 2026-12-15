# Sony Xperia 1 V 版 OrangeFox R12.1

[English](README.md) · 简体中文

适用于 Sony Xperia 1 V（`pdx234`，XQ-DQ72）的非官方 OrangeFox Recovery。此版本支持 CS40L25 触感反馈，并加宽了屏幕左右两侧的返回手势触发区域。

[下载发布包](https://github.com/bincat233/orangefox-pdx234/releases) · [查看构建记录](https://github.com/bincat233/orangefox-pdx234/actions/workflows/orangefox.yml)

## 使用 GitHub Actions 构建

打开 [OrangeFox Recovery Build](https://github.com/bincat233/orangefox-pdx234/actions/workflows/orangefox.yml)，点击 **Run workflow**，选择 `main` 分支运行。

工作流从 [sony-sm8550-TWRP](https://github.com/sony-sm8550-TWRP) 获取设备树，构建 `twrp_pdx234-eng` 目标。将 OrangeFox ZIP 和 MD5 校验文件发布到 GitHub Releases 需要 `contents: write` 权限。

## 在本地准备源码

按照[工作流中的同步步骤](.github/workflows/orangefox.yml)准备一份包含主题的全新 OrangeFox 12.1 源码。在本仓库根目录运行以下命令，按需替换源码路径。

```bash
./scripts/prepare.sh "$HOME/build/fox_12.1"
```

脚本会修改 `bootable/recovery`，并在 `device/sony/` 下创建 `pdx234` 和 `sm8550-common`。如果任一目录已存在，脚本会停止。
