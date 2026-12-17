# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.21"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.21/manina-darwin-arm64.tar.gz"
      sha256 "7691fb350a1bce17f58ed366e8394de4b1b55bd4655a67f435b21168cb11391c"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.21/manina-darwin-x64.tar.gz"
      sha256 "11086c2c2c2c78e964a2077f4660c429ccd5bede67f620265a94f7303fa7b03d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.21/manina-linux-arm64.tar.gz"
      sha256 "022b66f92d6af5908f75af90255abb7d801c71d59c0e01834bb2417838712495"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.21/manina-linux-x64.tar.gz"
      sha256 "402fc5702368607c1acd3d0e72832d4afc158c045c9c93ad1b39c8e391d96144"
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
