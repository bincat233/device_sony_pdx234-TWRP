# OrangeFox R12.1 · Sony Xperia 1 V (pdx234)

为 Sony Xperia 1 V（XQ-DQ72）构建非官方 OrangeFox R12.1，适配 CS40L25 触感反馈并扩大边缘返回手势区域。

[下载发布包](https://github.com/bincat233/orangefox-pdx234/releases) · [构建记录](https://github.com/bincat233/orangefox-pdx234/actions/workflows/orangefox.yml)

CI 直接从 [sony-sm8550-TWRP](https://github.com/sony-sm8550-TWRP) 获取两棵设备树。无需另外维护 fork 或初始化子模块。

## 构建

在 GitHub Actions 选择 `main` 分支，手动运行 `OrangeFox Recovery Build (pdx234, custom)`。工作流同步 OrangeFox 12.1 和依赖，调用 `scripts/prepare.sh`，选择 `twrp_pdx234-eng`，构建成功后发布 OrangeFox ZIP 和 MD5 到当前仓库的 Release。工作流需要 contents 写权限。

本地只准备源码时，先按 [工作流](.github/workflows/orangefox.yml) 的同步步骤准备全新的 OrangeFox 源码目录（含主题），然后从本仓库执行：

```bash
./scripts/prepare.sh "$HOME/build/fox_12.1"
```

脚本会修改源码目录中的 `bootable/recovery`，并在 `device/sony/` 下创建 `pdx234` 和 `sm8550-common`。已有任一目标目录时会停止。需要重试时先检查已有改动，使用干净的源码目录。

## 维护

| 文件 | 用途 |
| --- | --- |
| [sources.env](sources.env) | 固定两棵 Sony 设备树的提交。OrangeFox、主题及其他依赖仍跟随原工作流的分支 |
| [pdx234.patch](patches/device/pdx234.patch) | 关闭输入侧 AIDL 振动选项，保留维护者、OTA 和压缩配置 |
| [sm8550-common.patch](patches/device/sm8550-common.patch) | Recovery 启动时初始化 CS40L25 振动状态 |
| [haptics.patch](patches/recovery/haptics.patch) | 将振动时长和触发路径指向 CS40L25 |
| [gesture-zones.patch](patches/recovery/gesture-zones.patch) | 调整左右返回手势的触发宽度和灵敏度 |

升级时先核对上游差异，再更新对应的完整提交号和补丁。脚本用 `git apply --check` 校验上下文，失败时停止。设备树改动暂存在生成目录的 Git 索引中，可用 `git diff --cached` 查看。修改工作树后用 `git diff HEAD` 导出完整设备补丁。

## 迁移基线

`android-12.1` 和 `fox_12.1` 是历史分支，其工作流依赖已停用的 common fork。请使用 `main` 构建。

旧版机型树基线为 [1c7d7b4](https://github.com/bincat233/orangefox-pdx234/commit/1c7d7b4300959f69fa7633c319cf6bc811cdfe2c)。公共树基线为 [上游 c8b46a3](https://github.com/sony-sm8550-TWRP/device_sony_sm8550-common-TWRP/commit/c8b46a320de571a20c644013aec6fcc8e0b9f1f2) 加上本仓库的 `sm8550-common.patch`（原提交 `532cefb`）。迁移时排除移入本仓库的 `.github/` 和 `patches/` 后，两棵树的 `git write-tree` 结果分别为：

```text
pdx234         27fcc1c5707c489079a9c446d0453a8136247a10
sm8550-common  8eaf9867393b7632720bd9e9430961cc9ecaaa7c
```
