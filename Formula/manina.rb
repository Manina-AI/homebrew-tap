# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.63"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.63/manina-darwin-arm64.tar.gz"
      sha256 "ad92fa1f9f98c028e684c8fc5785268bd33e3cc8a465a847f1a701bcbb7bd246"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.63/manina-darwin-x64.tar.gz"
      sha256 "4d22d3aa0cf40c93726f9ceb91e364c9d00502c2b2a1ba71260b1dc40182144f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.63/manina-linux-arm64.tar.gz"
      sha256 "6fb6a36a93dc26707c9663dacc977e7bbfba011cb74207c541ff2dd28c20b859"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.63/manina-linux-x64.tar.gz"
      sha256 "a3b862382737bd94f490624765560572b3146aeea8b4202845a158d1e8390355"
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
