# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.67"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.67/manina-darwin-arm64.tar.gz"
      sha256 "5916fec8b4833a6c146d93dc2ab490e3d37956fa4433a3e1ac80694a5dcdceb8"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.67/manina-darwin-x64.tar.gz"
      sha256 "94b5a9f67d2c08d65eee16fc223358498c85997228c397e77ac60f59c5ce0469"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.67/manina-linux-arm64.tar.gz"
      sha256 "e45b9650f06cb1e5c4073cedabeabe494d4a214a6f67ff5d47e8c793fb2977c0"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.67/manina-linux-x64.tar.gz"
      sha256 "5c2de215cf6b10ef8cc963fa9b53a760020c2e62e16cac150041a98a986bee15"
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
