# Manina Homebrew tap

English | [简体中文](README.zh-CN.md)

**[Try Manina-4B in browser → manina.ai/llm](https://manina.ai/llm?utm_source=github&utm_medium=readme&utm_content=homebrew-tap)**

[Homebrew](https://brew.sh) formula for [Manina](https://github.com/Manina-AI/manina), the command line that controls a
real iPhone or Android phone, for you or for a coding agent.

```sh
brew install Manina-AI/tap/manina
manina
```

Naming the formula in full, as above, is enough for Homebrew to trust it. After a plain `brew tap Manina-AI/tap`,
newer Homebrew versions ask for that first: `brew trust --formula manina-ai/tap/manina`, then `brew install manina`.

`brew upgrade manina` brings it to the newest release. It runs on macOS (Apple Silicon and Intel) and Linux (x64 and
arm64), from the same release archives as the [installer](https://github.com/Manina-AI/manina#install), with the
helpers they carry in `native/`.

## Quickstart: locate an element in 5 lines

Get an API key at [manina.ai/llm](https://manina.ai/llm?utm_source=github&utm_medium=readme&utm_content=homebrew-tap), then send a screenshot and a plain-language target to `POST /v1/locate`:

```python
import base64, requests
img = base64.b64encode(open("screenshot.png", "rb").read()).decode()
r = requests.post("https://llm.manina.ai/v1/locate", json={"image": img, "text": "blue Login button"},
                  headers={"Authorization": "Bearer hsk_live_..."}).json()
print(r["point"] if r["on_screen"] else "not on screen")  # {'x': 1203, 'y': 330}
```

`point` is the tap point in the pixels of the screenshot you sent; don't tap when `on_screen` is `false`. $0.0003 per answered call, errors free, $0.10 signup credit. Full reference: [Locate API](https://manina.ai/docs/api-locate).

## How the formula is kept up to date

Each release of Manina-AI/manina rewrites [`Formula/manina.rb`](Formula/manina.rb) with its version and the checksums
from the release's `SHA256SUMS`, through [`scripts/bump.sh`](scripts/bump.sh):

```sh
sh scripts/bump.sh 0.2.15 SHA256SUMS
```

## Licence

Manina is source-available under the [Business Source License 1.1](https://github.com/Manina-AI/manina/blob/main/LICENSE).
This tap's own files (the formula and the script) are under the MIT licence.
