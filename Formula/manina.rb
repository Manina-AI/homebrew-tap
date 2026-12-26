# Written by scripts/bump.sh: run it rather than editing the version or the checksums by hand.
class Manina < Formula
  desc "Control a real iPhone or Android phone from the terminal or a coding agent"
  homepage "https://manina.ai"
  # Said here, not left to brew: it would read "64" from the Linux URLs (linux-x64, linux-arm64).
  version "0.2.52"
  license "BUSL-1.1"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The oldest macOS Manina runs on (MACOS_MIN in Manina-AI/manina): brew says so before it downloads anything.
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.52/manina-darwin-arm64.tar.gz"
      sha256 "46ce009ce062a64725a80c5fb0765f17cbf45ab17b6ecf934b9c3e38143b562b"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.52/manina-darwin-x64.tar.gz"
      sha256 "92b8e9e442c464538ba2c3c0b365fc748ab5f61ce9791815b36955c8a0325c14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.52/manina-linux-arm64.tar.gz"
      sha256 "c6a261003af93566d66b8e959dddf71c9c0abd35673f87e7300cd1053e4bc04f"
    end
    on_intel do
      url "https://github.com/Manina-AI/manina/releases/download/v0.2.52/manina-linux-x64.tar.gz"
      sha256 "e8b4e84b89edb866f0c07c876fe57a98d01e7521eeb73f8ba3b82dc8312dcdc3"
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
