# Manina Homebrew tap

[English](README.md) | 简体中文

**[浏览器在线试玩 Manina-4B → manina.ai/llm](https://manina.ai/llm?utm_source=github&utm_medium=readme&utm_content=homebrew-tap)**

[Manina](https://github.com/Manina-AI/manina) 的 [Homebrew](https://brew.sh) formula。Manina 是一个命令行工具，让你或编程 Agent
控制一台真实的 iPhone 或 Android 手机。

```sh
brew install Manina-AI/tap/manina
manina
```

像上面这样写全 formula 名，Homebrew 就会信任它。如果先单独执行了 `brew tap Manina-AI/tap`，较新的 Homebrew
会要求先执行 `brew trust --formula manina-ai/tap/manina`，再 `brew install manina`。

用 `brew upgrade manina` 更新到最新版本。支持 macOS（Apple Silicon 与 Intel）和 Linux（x64 与 arm64），
使用的是与[安装脚本](https://github.com/Manina-AI/manina/blob/main/README.zh-CN.md#安装)相同的发布包，包括其中 `native/` 里的辅助程序。

## 快速上手：5 行代码定位一个元素

先在 [manina.ai/llm](https://manina.ai/llm?utm_source=github&utm_medium=readme&utm_content=homebrew-tap) 拿一个 API key，再把截图和一句话描述的目标发给 `POST /v1/locate`：

```python
import base64, requests
img = base64.b64encode(open("screenshot.png", "rb").read()).decode()
r = requests.post("https://llm.manina.ai/v1/locate", json={"image": img, "text": "蓝色的登录按钮"},
                  headers={"Authorization": "Bearer hsk_live_..."}).json()
print(r["point"] if r["on_screen"] else "不在屏幕上")  # {'x': 1203, 'y': 330}
```

`point` 是点击位置，单位是你发送的截图的像素；`on_screen` 为 `false` 时不要点。每次成功应答 $0.0003，出错不收费，注册送 $0.10 额度。完整说明：[Locate API](https://manina.ai/zh/docs/api-locate)。

## Formula 如何保持更新

Manina-AI/manina 每次发版都会通过 [`scripts/bump.sh`](scripts/bump.sh)，用该版本号和发布里 `SHA256SUMS` 的校验和重写
[`Formula/manina.rb`](Formula/manina.rb)：

```sh
sh scripts/bump.sh 0.2.15 SHA256SUMS
```

## 许可

Manina 以 [Business Source License 1.1](https://github.com/Manina-AI/manina/blob/main/LICENSE) 源码可见（source-available）发布。
本 tap 自身的文件（formula 与脚本）采用 MIT 许可。
