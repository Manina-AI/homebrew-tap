# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.66"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.66/manina-darwin-arm64.tar.gz"
      sha256 "28a0e94182d149a865d435c631a55e544e8e030a4052d3cf6b2926b7004dc2d5"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.66/manina-darwin-x64.tar.gz"
      sha256 "21f748bd7cf15672446b7ba494c3936e858c129c90eb75d0a76d57e92a2962d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.66/manina-linux-arm64.tar.gz"
      sha256 "59bd2e470c4f52fe2b8cdee8a893f0e6e1ac5d9a37a6e45947fc13b3df2f3242"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.66/manina-linux-x64.tar.gz"
      sha256 "b7485e359517dca0f2067f7a38735ac0498171b12287830c9e43ac71d74ce393"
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
