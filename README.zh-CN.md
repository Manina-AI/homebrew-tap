# Manina Homebrew tap

[English](README.md) | 简体中文

[Manina](https://github.com/Manina-AI/manina) 的 [Homebrew](https://brew.sh) formula。Manina 是一个命令行工具，让你或编程 Agent
控制一台真实的 iPhone 或 Android 手机。

```sh
brew install Manina-AI/tap/manina
manina
```

用 `brew upgrade manina` 更新到最新版本。支持 macOS（Apple Silicon 与 Intel）和 Linux（x64 与 arm64），
使用的是与[安装脚本](https://github.com/Manina-AI/manina/blob/main/README.zh-CN.md#安装)相同的发布包，包括其中 `native/` 里的辅助程序。

## Formula 如何保持更新

Manina-AI/manina 每次发版都会通过 [`scripts/bump.sh`](scripts/bump.sh)，用该版本号和发布里 `SHA256SUMS` 的校验和重写
[`Formula/manina.rb`](Formula/manina.rb)：

```sh
sh scripts/bump.sh 0.2.15 SHA256SUMS
```

## 许可

Manina 以 [Business Source License 1.1](https://github.com/Manina-AI/manina/blob/main/LICENSE) 源码可见（source-available）发布。
本 tap 自身的文件（formula 与脚本）采用 MIT 许可。
