# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.49"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.49/manina-darwin-arm64.tar.gz"
      sha256 "12c6c64036478225a13f5c11cbc17c85669bce7c6d991e65d6ca9024c7b82ba1"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.49/manina-darwin-x64.tar.gz"
      sha256 "44c619c7188753f3ad252e5b7745d731c85edb839dfbcad83dbbab4f394328a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.49/manina-linux-arm64.tar.gz"
      sha256 "719a87605b622e9293e095c8f79b27cf2d135c9ed1f95bedade8df0b1d3fdb57"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.49/manina-linux-x64.tar.gz"
      sha256 "da10471b73735dfb204d5ac583fca178243d1eb4b8561cfb14eb44f9a450dddd"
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
