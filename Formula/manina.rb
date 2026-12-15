# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.20"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.20/manina-darwin-arm64.tar.gz"
      sha256 "6589ab131f9d37805dd88c1afc48ee3fa5f3c108b65504029927e65e59bbe637"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.20/manina-darwin-x64.tar.gz"
      sha256 "fbcbccecc1d2de077239e142eeda923562b39f872fd0c91a3d51032ed0686112"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.20/manina-linux-arm64.tar.gz"
      sha256 "32dcb4ce90ac39918dd96a2cd5ef821b05c76cfc3bca32d3fccd8945a309319a"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.20/manina-linux-x64.tar.gz"
      sha256 "49489dbc2f247309df0d52f71e24a4564807e4e3580bed076cc46da82d798434"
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
