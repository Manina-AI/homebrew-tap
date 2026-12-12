# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.16"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.16/manina-darwin-arm64.tar.gz"
      sha256 "4601d60e24cb5a67350a240b9b29e2f7628205c0fa4cc8c0b15f773a7e10f892"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.16/manina-darwin-x64.tar.gz"
      sha256 "d9238ce543fe66413ce859820e11aa1fef492bb2bf0167c3037d3301215c7b47"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.16/manina-linux-arm64.tar.gz"
      sha256 "4441f8e76d21f565a7bed7cb4d4fd0090abc44b1f3940af198393f8524071150"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.16/manina-linux-x64.tar.gz"
      sha256 "032f725abca335cc2aac146165f4339c922f341e377c46f69ede0fb7984c7243"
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
