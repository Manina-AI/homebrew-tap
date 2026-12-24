# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.48"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.48/manina-darwin-arm64.tar.gz"
      sha256 "aa19739a240dc0b09abb164a841b4b7ac4f52dee0e6ec5ed40eedc04e020aca8"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.48/manina-darwin-x64.tar.gz"
      sha256 "4d056c8464522686619cf631fd4639e57d0ea19fc75197fb72f009cf7fae72dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.48/manina-linux-arm64.tar.gz"
      sha256 "e9ca881f39c9e3d0c08110406326c4d97baecc1db36153dfaa0d91ff1b37cbb2"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.48/manina-linux-x64.tar.gz"
      sha256 "c8c111ea71ee3595edefdc8642fd40d39e1977e34c6fb8fd68c84c66650d02bf"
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
