# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.15"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.15/manina-darwin-arm64.tar.gz"
      sha256 "f1015f4a0fb8ba18457d2645c9cd0dc643f7432289f3118935cfae3c254fbb9a"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.15/manina-darwin-x64.tar.gz"
      sha256 "28fc7d724e885ee1b31c4040412a9f50c0b1dbec09ac83605a4e0c5ae06f461e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.15/manina-linux-arm64.tar.gz"
      sha256 "e387787affd8ac6cb9f1e93e9af595a83673d0200d740564d9a41faa1c2b231f"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.15/manina-linux-x64.tar.gz"
      sha256 "ff329fa342f6dde3743abfdc9f41d3505be7adf106c3c4b3b40b78714ef398cf"
    end
  end

  def install
    # The whole archive: the program finds its helpers (the AirPlay receiver, Manina.app) in native/ beside it.
    libexec.install Dir["*"]
    # A script that runs the program from libexec, so it finds native/ there.
    # No update notices: brew upgrade updates it.
    (bin/"manina").write_env_script libexec/"manina", MANINA_NO_UPDATE_CHECK: "1"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/manina --version")
  end
end
