# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.34"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.34/manina-darwin-arm64.tar.gz"
      sha256 "1db9d42977cc15e6da23468d57afb9b7ba2b68a8a1fd62778145642eb5f1cefb"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.34/manina-darwin-x64.tar.gz"
      sha256 "5636724422f47c2e335009036baad65b6e0e35538a69f1e1053e8911db022012"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.34/manina-linux-arm64.tar.gz"
      sha256 "76f3fe347564f3b3c6c43c6f9c3174449d21f261d09579117f184daab4171e50"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.34/manina-linux-x64.tar.gz"
      sha256 "ed78363a79947d0b636d5e694e1089b09413990397998b3ade8faca3771abe0b"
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
